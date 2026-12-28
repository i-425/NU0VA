import io.mesalabs.unica.settings.extra.DebugLogExporter;
public class DebugLogExporterTest {
    static void check(boolean c, String m) { if (!c) throw new AssertionError("FAIL: " + m); }
    public static void main(String[] args) {
        String kb = "<AndroidAttestation><Keybox><Key algorithm=\"ecdsa\">"
                + "<PrivateKey>-----BEGIN EC PRIVATE KEY-----\nSECRET_123\n-----END EC PRIVATE KEY-----</PrivateKey>"
                + "<Certificate>-----BEGIN CERTIFICATE-----\nCERT_A\n-----END CERTIFICATE-----</Certificate>"
                + "<Certificate>-----BEGIN CERTIFICATE-----\nCERT_B\n-----END CERTIFICATE-----</Certificate>"
                + "</Key></Keybox></AndroidAttestation>";
        String sum = DebugLogExporter.summarizeKeyboxXml(kb);
        System.out.println("Summary: " + sum);
        check(sum.contains("keybox_present=true") && sum.contains("has_ec=true") && sum.contains("cert_count=2") && !sum.contains("SECRET_123"), "summary");
        String red = DebugLogExporter.redactSensitive(kb + "\nunica_keybox_data=LEAK_XML\nAuthorization: Bearer ghp_SECRET\nCookie: sid=999\n");
        check(!red.contains("SECRET_123") && !red.contains("CERT_A") && !red.contains("LEAK_XML") && !red.contains("ghp_SECRET") && !red.contains("sid=999"), "redact");
        check(DebugLogExporter.isWarnOrErrorLine("12-28 19:00:00.123  1047  1612  2695 F libc    : Fatal signal 7"), "fatal");
        check(DebugLogExporter.isWarnOrErrorLine("12-28 19:00:00.123  1945  3048 E AudioTrack: underrun"), "err");
        check(!DebugLogExporter.isWarnOrErrorLine("12-28 19:00:00.123  1945  3048 D SurfaceFlinger: vsync"), "debug");
        check(DebugLogExporter.isTargetedLogLine("12-28 19:00:00.123 1000 1000 I CameraService_proxy: open"), "cam");
        check(DebugLogExporter.isSafePropLine("[ro.hwui.use_vulkan]: [true]") && !DebugLogExporter.isSafePropLine("[ro.serialno]: [R58R123]"), "props");
        System.out.println("ALL DEBUG LOG EXPORTER TESTS PASSED!");
    }
}
