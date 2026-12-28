import io.mesalabs.unica.nu0va.*;
import com.android.internal.org.bouncycastle.asn1.*;
import com.android.internal.org.bouncycastle.asn1.x500.X500Name;
import com.android.internal.org.bouncycastle.asn1.x509.*;
import com.android.internal.org.bouncycastle.cert.*;
import com.android.internal.org.bouncycastle.operator.*;
import java.io.*;
import java.math.BigInteger;
import java.security.*;
import java.security.cert.Certificate;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.security.spec.ECGenParameterSpec;
import java.util.*;
import javax.security.auth.x500.X500Principal;

public class Nu0vaCryptoTest {
    static ContentSigner ecSign(PrivateKey k) {
        return new ContentSigner() {
            final ByteArrayOutputStream b = new ByteArrayOutputStream();
            public AlgorithmIdentifier getAlgorithmIdentifier() {
                return new DefaultSignatureAlgorithmIdentifierFinder().find("SHA256withECDSA");
            }
            public OutputStream getOutputStream() { return b; }
            public byte[] getSignature() {
                try { Signature s = Signature.getInstance("SHA256withECDSA"); s.initSign(k); s.update(b.toByteArray()); return s.sign(); }
                catch (Exception e) { throw new RuntimeException(e); }
            }
        };
    }
    static String pem(String t, byte[] d) {
        return "-----BEGIN " + t + "-----\n" + Base64.getMimeEncoder(64, "\n".getBytes()).encodeToString(d) + "\n-----END " + t + "-----";
    }
    static X509Certificate makeCert(String iss, String sub, PublicKey pk, PrivateKey sk, Extension ext) throws Exception {
        Date n = new Date();
        X509v3CertificateBuilder b = new X509v3CertificateBuilder(
            new X500Name(iss), BigInteger.valueOf(System.nanoTime()), n, new Date(n.getTime() + 86400000L),
            new X500Name(sub), SubjectPublicKeyInfo.getInstance(pk.getEncoded()));
        if (ext != null) b.addExtension(ext);
        return (X509Certificate) CertificateFactory.getInstance("X.509")
            .generateCertificate(new ByteArrayInputStream(b.build(ecSign(sk)).getEncoded()));
    }
    static void verifyAttest(X509Certificate leaf, PublicKey issuerPk, String tag) throws Exception {
        leaf.verify(issuerPk);
        X509CertificateHolder h = new X509CertificateHolder(leaf.getEncoded());
        Extension e = h.getExtension(CertificateGenerator.ATTESTATION_OID);
        if (e == null) throw new AssertionError(tag + ": missing attestation OID");
        ASN1Sequence kd = ASN1Sequence.getInstance(e.getExtnValue().getOctets());
        int av = ((ASN1Integer) kd.getObjectAt(0)).intValueExact();
        int kv = ((ASN1Integer) kd.getObjectAt(2)).intValueExact();
        if (av != 300 || kv != 300) throw new AssertionError(tag + ": expected KM3 (300/300), got " + av + "/" + kv);
        ASN1Sequence tee = (ASN1Sequence) kd.getObjectAt(7);
        ASN1Sequence rot = null;
        for (ASN1Encodable el : tee) {
            ASN1TaggedObject t = (ASN1TaggedObject) el;
            if (t.getTagNo() == 704) rot = (ASN1Sequence) t.getBaseObject().toASN1Primitive();
        }
        if (rot == null || rot.size() != 4) throw new AssertionError(tag + ": bad RootOfTrust");
        boolean locked = ((ASN1Boolean) rot.getObjectAt(1)).isTrue();
        int state = ((ASN1Enumerated) rot.getObjectAt(2)).intValueExact();
        byte[] hash = ((ASN1OctetString) rot.getObjectAt(3)).getOctets();
        if (!locked || state != 0 || hash.length != 32) throw new AssertionError(tag + ": bad RoT values");
        System.out.println("PASS [" + tag + "]: sig=OK ver=" + av + "/" + kv + " locked=" + locked + " state=" + state + " hashLen=" + hash.length);
    }
    public static void main(String[] args) throws Exception {
        android.os.SystemProperties.M.put("ro.build.version.security_patch", "2026-12-01");
        android.os.SystemProperties.M.put("ro.build.version.release", "17");
        KeyPairGenerator kpg = KeyPairGenerator.getInstance("EC");
        kpg.initialize(new ECGenParameterSpec("secp256r1"));
        KeyPair ca = kpg.generateKeyPair();
        X509Certificate caCert = makeCert("CN=Droid CA,O=Google", "CN=Droid CA,O=Google", ca.getPublic(), ca.getPrivate(), null);
        String xml = "<AndroidAttestation><NumberOfKeyboxes>1</NumberOfKeyboxes><Keybox DeviceID=\"t\"><Key algorithm=\"ecdsa\">"
            + "<PrivateKey format=\"pem\">" + pem("PRIVATE KEY", ca.getPrivate().getEncoded()) + "</PrivateKey>"
            + "<CertificateChain><NumberOfCertificates>1</NumberOfCertificates><Certificate format=\"pem\">"
            + pem("CERTIFICATE", caCert.getEncoded()) + "</Certificate></CertificateChain></Key></Keybox></AndroidAttestation>";
        TrickyStoreService.setConfigSource(new TrickyStoreService.ConfigSource() {
            public String getTargets() { return "com.google.android.gms"; }
            public String getKeyBox() { return xml; }
            public String getPatchLevels() { return null; }
        });
        TrickyStoreService ts = TrickyStoreService.getInstance();
        ts.refreshTargets(); ts.refreshKeyBox();
        if (!ts.getKeyBoxManager().hasRkpKeybox()) throw new AssertionError("RKP not detected");
        if (AttestationUtils.getAttestVersion() != 300) throw new AssertionError("Attest ver != 300");
        System.out.println("PASS [Keybox+RKP]: loaded=true rkp=true attestVer=" + AttestationUtils.getAttestVersion());
        for (int alg : new int[] { 3, 1 }) {
            CertificateGenerator.KeyGenParameters p = new CertificateGenerator.KeyGenParameters();
            p.algorithm = alg; p.keySize = alg == 1 ? 2048 : 256; p.ecCurve = 1;
            p.attestationChallenge = "nu0va".getBytes(); p.certificateSerial = BigInteger.ONE;
            p.certificateSubject = new X500Principal("CN=Android Keystore Key");
            p.certificateNotBefore = new Date(); p.certificateNotAfter = new Date(System.currentTimeMillis() + 86400000L);
            p.attestationApplicationId = new byte[] { 0x30, 0x00 }; p.packages = new String[] { "com.google.android.gms" };
            KeyPair kp = CertificateGenerator.generateKeyPair(p);
            List<Certificate> ch = CertificateGenerator.generateCertificateChain(kp, p, 1, 10001);
            verifyAttest((X509Certificate) ch.get(0), ca.getPublic(), alg == 3 ? "GEN_EC" : "GEN_RSA_CROSS_EC");
        }
        ASN1Sequence km4Rot = new DERSequence(new ASN1Encodable[] { new DEROctetString(new byte[32]), ASN1Boolean.FALSE, new ASN1Enumerated(2) });
        ASN1Sequence km4Tee = new DERSequence(new DERTaggedObject(true, 704, km4Rot));
        ASN1Sequence km4Kd = new DERSequence(new ASN1Encodable[] { new ASN1Integer(4), new ASN1Enumerated(1), new ASN1Integer(4),
            new ASN1Enumerated(1), new DEROctetString("chal".getBytes()), new DEROctetString(new byte[0]), new DERSequence(), km4Tee });
        KeyPair tee = kpg.generateKeyPair();
        X509Certificate km4Leaf = makeCert("CN=OldTEE", "CN=Android Keystore Key", tee.getPublic(), tee.getPrivate(),
            new Extension(CertificateGenerator.ATTESTATION_OID, false, km4Kd.getEncoded()));
        Certificate[] hacked = CertificateHacker.hackCertificateChain(new Certificate[] { km4Leaf }, new String[] { "com.google.android.gms" });
        verifyAttest((X509Certificate) hacked[0], ca.getPublic(), "LEAF_HACK_KM4_TO_KM3");
        Certificate[] again = CertificateHacker.hackCertificateChain(hacked, new String[] { "com.google.android.gms" });
        if (!Arrays.equals(hacked[0].getEncoded(), again[0].getEncoded())) throw new AssertionError("Not idempotent");
        System.out.println("PASS [IDEMPOTENT]: exact leaf preserved\nALL CRYPTO UNIT TESTS PASSED!");
    }
}
