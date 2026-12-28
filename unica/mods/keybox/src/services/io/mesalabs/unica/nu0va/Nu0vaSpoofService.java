package io.mesalabs.unica.nu0va;
import android.app.AppGlobals;
import android.hardware.security.keymint.*;
import android.os.*;
import android.security.keymaster.KeymasterDefs;
import android.util.Log;
import java.io.*;
import java.math.BigInteger;
import java.nio.charset.StandardCharsets;
import java.security.*;
import java.security.cert.*;
import java.util.*;
import javax.security.auth.x500.X500Principal;

public final class Nu0vaSpoofService extends Binder {
    private static final String TAG = "Nu0vaSpoofService";
    public static boolean isEnabledAndLoaded() {
        return SystemProperties.getBoolean("persist.sys.unica.keybox", true)
                && TrickyStoreService.getInstance().hasKeyboxes();
    }
    @Override
    protected boolean onTransact(int c, Parcel d, Parcel r, int f) throws RemoteException {
        if (c < FIRST_CALL_TRANSACTION || c > Nu0vaSpoofProtocol.TX_GENERATE_ATTESTATION)
            return super.onTransact(c, d, r, f);
        d.enforceInterface(Nu0vaSpoofProtocol.DESCRIPTOR);
        final int uid = Binder.getCallingUid();
        final long tok = Binder.clearCallingIdentity();
        try {
            if (c == Nu0vaSpoofProtocol.TX_IS_KEYBOX_LOADED) {
                r.writeNoException(); r.writeInt(isEnabledAndLoaded() ? 1 : 0); return true;
            } else if (c == Nu0vaSpoofProtocol.TX_GET_TARGET_MODE) {
                r.writeNoException(); r.writeInt(resolveUidMode(uid)); return true;
            } else if (c == Nu0vaSpoofProtocol.TX_PROCESS_CHAIN) {
                byte[][] o = handleProcessChain(uid, d.createByteArray(), d.createByteArray());
                r.writeNoException(); r.writeInt(o != null ? 1 : 0);
                if (o != null) { r.writeByteArray(o[0]); r.writeByteArray(o[1]); }
                return true;
            } else if (c == Nu0vaSpoofProtocol.TX_GENERATE_ATTESTATION) {
                byte[][] o = handleGenerate(uid, d.createTypedArray(KeyParameter.CREATOR), d.readInt());
                r.writeNoException(); r.writeInt(o != null ? 1 : 0);
                if (o != null) { r.writeByteArray(o[0]); r.writeByteArray(o[1]); r.writeByteArray(o[2]); }
                return true;
            }
            return false;
        } finally { Binder.restoreCallingIdentity(tok); }
    }
    private static String[] pkgsFor(int uid) {
        try { return AppGlobals.getPackageManager().getPackagesForUid(uid); }
        catch (Throwable t) { return null; }
    }
    private static int resolveUidMode(int uid) {
        if (!isEnabledAndLoaded()) return Nu0vaSpoofProtocol.MODE_NONE;
        TrickyStoreService.Mode m = TrickyStoreService.getInstance().resolveMode(pkgsFor(uid));
        if (m == TrickyStoreService.Mode.GENERATE) return Nu0vaSpoofProtocol.MODE_GENERATE;
        if (m == TrickyStoreService.Mode.LEAF_HACK) return Nu0vaSpoofProtocol.MODE_LEAF_HACK;
        return m == TrickyStoreService.Mode.AUTO ? Nu0vaSpoofProtocol.MODE_AUTO : Nu0vaSpoofProtocol.MODE_NONE;
    }
    private static byte[][] handleProcessChain(int uid, byte[] lf, byte[] rs) {
        if (!isEnabledAndLoaded() || lf == null || lf.length == 0) return null;
        String[] ps = pkgsFor(uid);
        if (TrickyStoreService.getInstance().resolveMode(ps) == null) return null;
        try {
            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            X509Certificate leaf = (X509Certificate) cf.generateCertificate(new ByteArrayInputStream(lf));
            Collection<? extends java.security.cert.Certificate> rest = (rs == null || rs.length == 0)
                    ? Collections.emptyList() : cf.generateCertificates(new ByteArrayInputStream(rs));
            List<java.security.cert.Certificate> in = new ArrayList<>(rest.size() + 1);
            in.add(leaf); in.addAll(rest);
            java.security.cert.Certificate[] orig = in.toArray(new java.security.cert.Certificate[0]);
            java.security.cert.Certificate[] out = CertificateHacker.hackCertificateChain(orig, ps);
            if (out == null || out == orig || out.length == 0) return null;
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            for (int i = 1; i < out.length; i++) b.write(out[i].getEncoded());
            return new byte[][] { out[0].getEncoded(), b.toByteArray() };
        } catch (Throwable t) { Log.w(TAG, "processChain failed", t); return null; }
    }
    private static byte[] idB(String a, String b) {
        String v = (a == null || a.isEmpty() || "unknown".equalsIgnoreCase(a)) ? b : a;
        return (v == null || v.isEmpty()) ? null : v.getBytes(StandardCharsets.UTF_8);
    }
    private static byte[][] handleGenerate(int uid, KeyParameter[] ps, int sec) {
        if (!isEnabledAndLoaded() || ps == null) return null;
        String[] pkgs = pkgsFor(uid);
        if (TrickyStoreService.getInstance().resolveMode(pkgs) == null) return null;
        try {
            CertificateGenerator.KeyGenParameters kp = new CertificateGenerator.KeyGenParameters();
            kp.packages = pkgs;
            for (KeyParameter p : ps) {
                switch (p.tag) {
                    case Tag.ALGORITHM: kp.algorithm = p.value.getAlgorithm(); break;
                    case Tag.KEY_SIZE: kp.keySize = p.value.getInteger(); break;
                    case Tag.EC_CURVE: kp.ecCurve = p.value.getEcCurve(); break;
                    case Tag.PURPOSE: kp.purpose.add(p.value.getKeyPurpose()); break;
                    case Tag.DIGEST: kp.digest.add(p.value.getDigest()); break;
                    case Tag.PADDING: kp.padding.add(p.value.getPaddingMode()); break;
                    case Tag.ATTESTATION_CHALLENGE: kp.attestationChallenge = p.value.getBlob(); break;
                    case Tag.RSA_PUBLIC_EXPONENT: kp.rsaPublicExponent = BigInteger.valueOf(p.value.getLongInteger()); break;
                    case Tag.RSA_OAEP_MGF_DIGEST: kp.rsaOaepMgfDigest.add(p.value.getDigest()); break;
                    case Tag.CERTIFICATE_SERIAL: kp.certificateSerial = new BigInteger(1, p.value.getBlob()); break;
                    case Tag.CERTIFICATE_NOT_BEFORE: kp.certificateNotBefore = new Date(p.value.getDateTime()); break;
                    case Tag.CERTIFICATE_NOT_AFTER: kp.certificateNotAfter = new Date(p.value.getDateTime()); break;
                    case Tag.CERTIFICATE_SUBJECT: kp.certificateSubject = new X500Principal(p.value.getBlob()); break;
                    case Tag.ATTESTATION_APPLICATION_ID: kp.attestationApplicationId = p.value.getBlob(); break;
                    case Tag.ATTESTATION_ID_BRAND: kp.brand = idB(Build.BRAND_FOR_ATTESTATION, Build.BRAND); break;
                    case Tag.ATTESTATION_ID_DEVICE: kp.device = idB(Build.DEVICE_FOR_ATTESTATION, Build.DEVICE); break;
                    case Tag.ATTESTATION_ID_PRODUCT: kp.product = idB(Build.PRODUCT_FOR_ATTESTATION, Build.PRODUCT); break;
                    case Tag.ATTESTATION_ID_MANUFACTURER: kp.manufacturer = idB(Build.MANUFACTURER_FOR_ATTESTATION, Build.MANUFACTURER); break;
                    case Tag.ATTESTATION_ID_MODEL: kp.model = idB(Build.MODEL_FOR_ATTESTATION, Build.MODEL); break;
                    default: kp.addUserAuthParameter(p); break;
                }
            }
            if (kp.algorithm == 0) kp.algorithm = KeymasterDefs.KM_ALGORITHM_EC;
            if (kp.keySize == 0) kp.keySize = kp.algorithm == KeymasterDefs.KM_ALGORITHM_RSA ? 2048 : 256;
            if (kp.certificateSubject == null) kp.certificateSubject = new X500Principal("CN=Android Keystore Key");
            if (kp.certificateSerial == null) kp.certificateSerial = new BigInteger(63, new SecureRandom());
            if (kp.certificateNotBefore == null) kp.certificateNotBefore = new Date();
            if (kp.certificateNotAfter == null) { Calendar c = Calendar.getInstance(); c.add(Calendar.YEAR, 1); kp.certificateNotAfter = c.getTime(); }
            KeyPair pair = CertificateGenerator.generateKeyPair(kp);
            if (pair == null) return null;
            List<java.security.cert.Certificate> ch = CertificateGenerator.generateCertificateChain(pair, kp, sec, uid);
            if (ch == null || ch.isEmpty()) return null;
            ByteArrayOutputStream b = new ByteArrayOutputStream();
            for (int i = 1; i < ch.size(); i++) b.write(ch.get(i).getEncoded());
            return new byte[][] { pair.getPrivate().getEncoded(), ch.get(0).getEncoded(), b.toByteArray() };
        } catch (Throwable t) { Log.e(TAG, "generate failed", t); return null; }
    }
}
