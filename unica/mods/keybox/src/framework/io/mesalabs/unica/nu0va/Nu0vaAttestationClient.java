package io.mesalabs.unica.nu0va;
import android.hardware.security.keymint.*;
import android.os.*;
import android.security.*;
import android.security.keymaster.KeymasterDefs;
import android.system.keystore2.*;
import android.util.Log;
import java.util.*;

public final class Nu0vaAttestationClient {
    private static final String TAG = "Nu0vaAttestClient";
    private static IBinder svc() { return ServiceManager.checkService(Nu0vaSpoofProtocol.SERVICE_NAME); }
    public static boolean isKeyboxLoaded() {
        return queryInt(Nu0vaSpoofProtocol.TX_IS_KEYBOX_LOADED) == 1;
    }
    private static int getTargetMode() {
        return queryInt(Nu0vaSpoofProtocol.TX_GET_TARGET_MODE);
    }
    private static int queryInt(int code) {
        IBinder b = svc(); if (b == null) return 0;
        Parcel d = Parcel.obtain(), r = Parcel.obtain();
        try {
            d.writeInterfaceToken(Nu0vaSpoofProtocol.DESCRIPTOR);
            b.transact(code, d, r, 0); r.readException(); return r.readInt();
        } catch (Throwable t) { return 0; } finally { d.recycle(); r.recycle(); }
    }
    private static byte[][] callProcess(byte[] leaf, byte[] rest) {
        IBinder b = svc(); if (b == null) return null;
        Parcel d = Parcel.obtain(), r = Parcel.obtain();
        try {
            d.writeInterfaceToken(Nu0vaSpoofProtocol.DESCRIPTOR);
            d.writeByteArray(leaf); d.writeByteArray(rest);
            b.transact(Nu0vaSpoofProtocol.TX_PROCESS_CHAIN, d, r, 0); r.readException();
            if (r.readInt() == 0) return null;
            return new byte[][] { r.createByteArray(), r.createByteArray() };
        } catch (Throwable t) { Log.w(TAG, "processChain IPC fail", t); return null; }
        finally { d.recycle(); r.recycle(); }
    }
    private static byte[][] callGen(Collection<KeyParameter> args, int sec) {
        IBinder b = svc(); if (b == null) return null;
        Parcel d = Parcel.obtain(), r = Parcel.obtain();
        try {
            d.writeInterfaceToken(Nu0vaSpoofProtocol.DESCRIPTOR);
            d.writeTypedArray(args.toArray(new KeyParameter[0]), 0); d.writeInt(sec);
            b.transact(Nu0vaSpoofProtocol.TX_GENERATE_ATTESTATION, d, r, 0); r.readException();
            if (r.readInt() == 0) return null;
            return new byte[][] { r.createByteArray(), r.createByteArray(), r.createByteArray() };
        } catch (Throwable t) { Log.w(TAG, "gen IPC fail", t); return null; }
        finally { d.recycle(); r.recycle(); }
    }
    private static boolean hasChallenge(Collection<KeyParameter> args) {
        for (KeyParameter p : args) if (p.tag == Tag.ATTESTATION_CHALLENGE) return true;
        return false;
    }
    private static Collection<KeyParameter> buildImportArgs(Collection<KeyParameter> gen) {
        List<KeyParameter> out = new ArrayList<>();
        int algo = 0, ks = 0; boolean hasCurve = false;
        for (KeyParameter p : gen) {
            switch (p.tag) {
                case Tag.ALGORITHM: algo = p.value.getAlgorithm(); out.add(p); break;
                case Tag.KEY_SIZE: ks = p.value.getInteger(); break;
                case Tag.EC_CURVE: hasCurve = true; out.add(p); break;
                case Tag.ATTESTATION_CHALLENGE: case Tag.ATTESTATION_APPLICATION_ID:
                case Tag.ATTESTATION_ID_BRAND: case Tag.ATTESTATION_ID_DEVICE:
                case Tag.ATTESTATION_ID_PRODUCT: case Tag.ATTESTATION_ID_SERIAL:
                case Tag.ATTESTATION_ID_IMEI: case Tag.ATTESTATION_ID_SECOND_IMEI:
                case Tag.ATTESTATION_ID_MEID: case Tag.ATTESTATION_ID_MANUFACTURER:
                case Tag.ATTESTATION_ID_MODEL: case Tag.DEVICE_UNIQUE_ATTESTATION:
                case Tag.INCLUDE_UNIQUE_ID: case Tag.RESET_SINCE_ID_ROTATION:
                case Tag.CERTIFICATE_NOT_BEFORE: case Tag.CERTIFICATE_NOT_AFTER:
                case Tag.CERTIFICATE_SERIAL: case Tag.CERTIFICATE_SUBJECT: break;
                default: out.add(p); break;
            }
        }
        if (algo == KeymasterDefs.KM_ALGORITHM_EC && !hasCurve) {
            KeyParameter c = new KeyParameter(); c.tag = Tag.EC_CURVE;
            c.value = KeyParameterValue.ecCurve(ks == 384 ? 2 : (ks == 521 ? 3 : 1));
            out.add(c);
        }
        return out;
    }
    private static KeyMetadata doImport(KeyStoreSecurityLevel sl, KeyDescriptor d, Collection<KeyParameter> a, int fl, int sec) {
        byte[][] g = callGen(a, sec); if (g == null) return null;
        try {
            KeyMetadata m = sl.importKey(d, null, buildImportArgs(a), fl, g[0]);
            KeyStore2.getInstance().updateSubcomponents(m.key, g[1], g[2]);
            m.certificate = g[1]; m.certificateChain = g[2]; return m;
        } catch (Throwable t) { Log.w(TAG, "importKey fallback fail", t); return null; }
    }
    public static KeyMetadata onGenerateKey(int sec, KeyStoreSecurityLevel sl, KeyDescriptor d, KeyDescriptor ak, Collection<KeyParameter> a, int fl, byte[] ent) throws KeyStoreException {
        if (ak != null || a == null || !hasChallenge(a)) return sl.generateKey(d, ak, a, fl, ent);
        int mode = getTargetMode();
        if (mode == Nu0vaSpoofProtocol.MODE_NONE) return sl.generateKey(d, ak, a, fl, ent);
        if (mode == Nu0vaSpoofProtocol.MODE_GENERATE) {
            KeyMetadata m = doImport(sl, d, a, fl, sec);
            return m != null ? m : sl.generateKey(d, ak, a, fl, ent);
        }
        try {
            KeyMetadata m = sl.generateKey(d, ak, a, fl, ent);
            if (m != null && m.certificate != null) {
                byte[][] h = callProcess(m.certificate, m.certificateChain);
                if (h != null) {
                    KeyStore2.getInstance().updateSubcomponents(m.key, h[0], h[1]);
                    m.certificate = h[0]; m.certificateChain = h[1];
                }
            }
            return m;
        } catch (KeyStoreException e) {
            if (mode == Nu0vaSpoofProtocol.MODE_AUTO) {
                KeyMetadata m = doImport(sl, d, a, fl, sec);
                if (m != null) return m;
            }
            throw e;
        }
    }
}
