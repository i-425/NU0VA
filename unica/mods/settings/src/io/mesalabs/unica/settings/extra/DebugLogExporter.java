package io.mesalabs.unica.settings.extra;

import android.app.Activity;
import android.content.*;
import android.content.pm.*;
import android.net.Uri;
import android.os.*;
import android.provider.*;
import android.util.Log;
import android.widget.Toast;
import androidx.core.content.FileProvider;
import io.mesalabs.unica.utils.Utils;
import java.io.*;
import java.nio.charset.StandardCharsets;
import java.security.MessageDigest;
import java.text.SimpleDateFormat;
import java.util.*;
import java.util.concurrent.atomic.AtomicBoolean;
import java.util.regex.*;

public final class DebugLogExporter {
    private static final String TAG = "Nu0vaDebugLog";
    private static final String AUTHORITY = "com.android.settings.files";
    private static final AtomicBoolean sExporting = new AtomicBoolean(false);

    private static final Pattern WARN_ERR_PAT = Pattern.compile(
            "^\\d{2}-\\d{2}\\s+\\d{2}:\\d{2}:\\d{2}\\.\\d+\\s+(?:\\S+\\s+){2,3}[WEF]\\s+");
    private static final Pattern TARGETED_PAT = Pattern.compile(
            "nu0va|trickystore|keybox|playintegrity|pifutils|choidujour|updatercontroller|"
            + "keystore|attest|avc:\\s*denied|fatal exception|androidruntime|gms\\.unstable|"
            + "samsungprops|gamesprops|unica|soundtrigger|cameraservice|audio_hw|timecheck|"
            + "mdnie|ead_|biometric|fingerprint|refresh", Pattern.CASE_INSENSITIVE);
    private static final Pattern PEM_KEY_PAT = Pattern.compile(
            "-----BEGIN [^-]*PRIVATE KEY-----.*?-----END [^-]*PRIVATE KEY-----", Pattern.DOTALL | Pattern.CASE_INSENSITIVE);
    private static final Pattern PEM_CERT_PAT = Pattern.compile(
            "-----BEGIN [^-]*CERTIFICATE-----.*?-----END [^-]*CERTIFICATE-----", Pattern.DOTALL | Pattern.CASE_INSENSITIVE);
    private static final Pattern XML_KEY_PAT = Pattern.compile(
            "<PrivateKey[^>]*>.*?</PrivateKey>", Pattern.DOTALL | Pattern.CASE_INSENSITIVE);
    private static final Pattern XML_CERT_PAT = Pattern.compile(
            "<Certificate[^>]*>.*?</Certificate>", Pattern.DOTALL | Pattern.CASE_INSENSITIVE);
    private static final Pattern KEYBOX_SET_PAT = Pattern.compile(
            "(unica_keybox_data\\s*[:=]\\s*)([^\\r\\n]+)", Pattern.CASE_INSENSITIVE);
    private static final Pattern AUTH_HDR_PAT = Pattern.compile(
            "((?:Authorization|Cookie)\\s*:\\s*)([^\\r\\n]+)", Pattern.CASE_INSENSITIVE);
    private static final Pattern CERT_TAG_PAT = Pattern.compile("<Certificate\\b", Pattern.CASE_INSENSITIVE);

    private static final String[] SAFE_PROPS = {
            "ro.unica.", "persist.sys.unica.", "persist.sys.pif.", "ro.boot.verified", "ro.boot.vbmeta",
            "ro.boot.flash", "ro.boot.warranty", "ro.warranty_bit", "sys.oem_unlock_allowed",
            "ro.hwui.", "debug.hwui.", "ro.surface_flinger.", "ro.lmk.", "ro.build.display.id",
            "ro.build.fingerprint", "ro.build.tags", "ro.build.type", "ro.build.version.",
            "ro.product.model", "ro.product.device", "ro.boot.em.model", "gsm.version.baseband"
    };
    private static final String[] PACKAGES = {
            "io.mesalabs.choidujour", "com.google.android.gms", "com.android.vending",
            "com.android.settings", "com.android.systemui", "com.sec.android.app.launcher",
            "com.sec.android.app.camera"
    };

    private DebugLogExporter() {}

    public static void exportAndShare(final Context ctx) {
        if (ctx == null) return;
        String collecting = str(ctx, "unica_debug_log_toast_collecting", "Collecting NU0VA debug log...");
        if (!sExporting.compareAndSet(false, true)) { toast(ctx, collecting); return; }
        toast(ctx, collecting);
        new Thread(new ExportTask(ctx), "Nu0vaDebugLogExport").start();
    }

    private static final class ExportTask implements Runnable {
        private final Context mCtx;
        ExportTask(Context c) { mCtx = c; }
        @Override public void run() {
            try {
                String fn = "NU0VA_debug_" + new SimpleDateFormat("yyyyMMdd_HHmmss", Locale.US).format(new Date()) + ".txt";
                byte[] data = redactSensitive(buildReport(mCtx)).getBytes(StandardCharsets.UTF_8);
                boolean saved = saveToDownloads(mCtx, fn, data);
                File share = writeShareFile(mCtx, fn, data);
                if (saved) {
                    String tpl = str(mCtx, "unica_debug_log_toast_saved", "Saved to Downloads/%s");
                    try { toast(mCtx, String.format(Locale.getDefault(), tpl, fn)); }
                    catch (Throwable ignored) { toast(mCtx, "Saved to Downloads/" + fn); }
                }
                if (share != null) shareOnMain(mCtx, share, fn);
                else if (!saved) toast(mCtx, str(mCtx, "unica_debug_log_toast_failed", "Failed to export debug log."));
            } catch (Throwable t) {
                Log.e(TAG, "Debug log export failed", t);
                toast(mCtx, str(mCtx, "unica_debug_log_toast_failed", "Failed to export debug log."));
            } finally { sExporting.set(false); }
        }
    }

    private static String buildReport(Context ctx) {
        StringBuilder sb = new StringBuilder(65536);
        SimpleDateFormat utc = new SimpleDateFormat("yyyy-MM-dd HH:mm:ss 'UTC'", Locale.US);
        utc.setTimeZone(TimeZone.getTimeZone("UTC"));
        sb.append("=== NU0VA System & Spoofing Debug Report ===\n")
          .append("Generated : ").append(utc.format(new Date())).append('\n')
          .append("ROM       : ").append(prop("ro.unica.version")).append(" (").append(prop("ro.unica.codename")).append(")\n")
          .append("Device    : ").append(prop("ro.unica.device")).append(" / ").append(Build.MODEL).append(" (").append(Build.DEVICE).append(")\n")
          .append("Android   : ").append(Build.VERSION.RELEASE).append(" (SDK ").append(Build.VERSION.SDK_INT)
          .append(", Patch ").append(Build.VERSION.SECURITY_PATCH).append(")\n")
          .append("SELinux   : ").append(firstLine("/sys/fs/selinux/enforce")).append('\n')
          .append("Uptime    : ").append(firstLine("/proc/uptime")).append('\n')
          .append("Memory    : ").append(memSummary()).append('\n')
          .append("Kernel    : ").append(firstLine("/proc/version")).append("\n\n");

        sb.append("[1. SYSTEM, DISPLAY, PERFORMANCE & SPOOF PROPS]\n");
        appendProps(sb);
        sb.append("\n[2. NU0VA ATTESTATION & KEYBOX STATE (REDACTED)]\n");
        appendSpoofState(ctx, sb);
        sb.append("\n[3. KEY SYSTEM & APP PACKAGES]\n");
        appendPackages(ctx, sb);
        sb.append('\n');
        appendLogcatSections(sb);
        sb.append("[7. RECENT CRASH BUFFER (LAST 150 LINES)]\n");
        appendCrashLogcat(sb);
        return sb.toString();
    }

    private static void appendProps(StringBuilder sb) {
        java.lang.Process p = null; int n = 0;
        try {
            p = new ProcessBuilder("/system/bin/getprop").redirectErrorStream(true).start();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), StandardCharsets.UTF_8))) {
                for (String l; (l = br.readLine()) != null; ) {
                    if (isSafePropLine(l)) { sb.append(l).append('\n'); n++; }
                }
            }
        } catch (Throwable t) { sb.append("(getprop error: ").append(t.getMessage()).append(")\n"); }
        finally { if (p != null) p.destroy(); }
        if (n == 0) {
            for (String k : new String[]{"ro.unica.version", "persist.sys.unica.keybox", "persist.sys.pif.enabled", "persist.sys.pif.version"})
                sb.append(k).append('=').append(prop(k)).append('\n');
        }
    }

    public static boolean isSafePropLine(String l) {
        if (l == null || !l.startsWith("[")) return false;
        int end = l.indexOf(']');
        if (end <= 1) return false;
        String key = l.substring(1, end);
        for (String pre : SAFE_PROPS) if (key.startsWith(pre)) return true;
        return false;
    }

    private static void appendSpoofState(Context ctx, StringBuilder sb) {
        try { sb.append("nu0va_spoof_service=").append(ServiceManager.checkService("nu0va_spoof") != null ? "registered" : "MISSING").append('\n'); }
        catch (Throwable t) { sb.append("nu0va_spoof_service=error(").append(t.getMessage()).append(")\n"); }
        try {
            ContentResolver cr = ctx.getContentResolver();
            sb.append(summarizeKeyboxXml(Settings.Secure.getString(cr, "unica_keybox_data"))).append('\n');
            String t = Settings.Secure.getString(cr, "unica_trickystore_target");
            String pat = Settings.Secure.getString(cr, "unica_trickystore_patch");
            sb.append("trickystore_custom_targets=").append(t == null || t.trim().isEmpty() ? "(default)" : t.trim()).append('\n');
            sb.append("trickystore_custom_patch=").append(pat == null || pat.trim().isEmpty() ? "(default)" : pat.trim()).append('\n');
        } catch (Throwable t) { sb.append("keybox_state_error=").append(t.getMessage()).append('\n'); }
    }

    public static String summarizeKeyboxXml(String xml) {
        if (xml == null || xml.trim().isEmpty()) return "keybox_present=false";
        String lo = xml.toLowerCase(Locale.US);
        boolean ec = lo.contains("algorithm=\"ecdsa\"") || lo.contains("algorithm=\"ec\"");
        boolean rsa = lo.contains("algorithm=\"rsa\"");
        int certs = 0; Matcher m = CERT_TAG_PAT.matcher(xml); while (m.find()) certs++;
        String sha = "err";
        try {
            byte[] d = MessageDigest.getInstance("SHA-256").digest(xml.getBytes(StandardCharsets.UTF_8));
            StringBuilder h = new StringBuilder(8);
            for (int i = 0; i < 4 && i < d.length; i++) h.append(String.format(Locale.US, "%02x", d[i] & 0xff));
            sha = h.toString();
        } catch (Throwable ignored) {}
        return "keybox_present=true length_bytes=" + xml.length() + " has_ec=" + ec
                + " has_rsa=" + rsa + " cert_count=" + certs + " sha256_prefix=" + sha;
    }

    private static void appendPackages(Context ctx, StringBuilder sb) {
        PackageManager pm = ctx.getPackageManager();
        for (String pkg : PACKAGES) {
            try { PackageInfo pi = pm.getPackageInfo(pkg, 0); sb.append(pkg).append('=').append(pi.versionName).append(" (").append(pi.getLongVersionCode()).append(")\n"); }
            catch (Throwable t) { sb.append(pkg).append("=NOT_INSTALLED\n"); }
        }
    }

    private static void appendLogcatSections(StringBuilder sb) {
        ArrayDeque<String> we = new ArrayDeque<>(501), tgt = new ArrayDeque<>(351), rec = new ArrayDeque<>(351);
        int scanned = 0; String err = null; java.lang.Process p = null;
        try {
            p = new ProcessBuilder("/system/bin/logcat", "-d", "-v", "threadtime", "-t", "5000").redirectErrorStream(true).start();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), StandardCharsets.UTF_8))) {
                for (String l; (l = br.readLine()) != null && scanned < 10000; ) {
                    scanned++;
                    push(rec, l, 350);
                    if (isWarnOrErrorLine(l)) push(we, l, 500);
                    if (isTargetedLogLine(l)) push(tgt, l, 350);
                }
            }
        } catch (Throwable t) { err = t.getMessage(); }
        finally { if (p != null) p.destroy(); }
        sb.append("[4. ALL-SUBSYSTEM WARNINGS & ERRORS (LAST 500)]\n"); dump(sb, we, err, scanned);
        sb.append("\n[5. NU0VA / SPOOF / OTA / HAL DIAGNOSTICS (LAST 350)]\n"); dump(sb, tgt, err, scanned);
        sb.append("\n[6. UNFILTERED RECENT LOGCAT TAIL (LAST 350)]\n"); dump(sb, rec, err, scanned);
        sb.append('\n');
    }

    private static void push(ArrayDeque<String> q, String s, int max) { if (q.size() >= max) q.removeFirst(); q.addLast(s); }
    private static void dump(StringBuilder sb, ArrayDeque<String> q, String err, int n) {
        if (err != null) sb.append("(logcat error: ").append(err).append(")\n");
        else if (q.isEmpty()) sb.append("(no matching lines; scanned ").append(n).append(" lines)\n");
        else for (String s : q) sb.append(s).append('\n');
    }

    private static void appendCrashLogcat(StringBuilder sb) {
        java.lang.Process p = null; int n = 0;
        try {
            p = new ProcessBuilder("/system/bin/logcat", "-b", "crash", "-d", "-v", "threadtime", "-t", "150").redirectErrorStream(true).start();
            try (BufferedReader br = new BufferedReader(new InputStreamReader(p.getInputStream(), StandardCharsets.UTF_8))) {
                for (String l; (l = br.readLine()) != null && n < 155; n++) sb.append(l).append('\n');
            }
        } catch (Throwable t) { sb.append("(crash logcat error: ").append(t.getMessage()).append(")\n"); }
        finally { if (p != null) p.destroy(); }
        if (n == 0) sb.append("(no recent crashes)\n");
    }

    public static boolean isWarnOrErrorLine(String l) { return l != null && WARN_ERR_PAT.matcher(l).find(); }
    public static boolean isTargetedLogLine(String l) { return l != null && TARGETED_PAT.matcher(l).find(); }

    public static String redactSensitive(String in) {
        if (in == null) return "";
        String o = PEM_KEY_PAT.matcher(in).replaceAll("[REDACTED_PRIVATE_KEY]");
        o = PEM_CERT_PAT.matcher(o).replaceAll("[REDACTED_CERTIFICATE]");
        o = XML_KEY_PAT.matcher(o).replaceAll("<PrivateKey>[REDACTED]</PrivateKey>");
        o = XML_CERT_PAT.matcher(o).replaceAll("<Certificate>[REDACTED]</Certificate>");
        o = KEYBOX_SET_PAT.matcher(o).replaceAll("$1[REDACTED]");
        return AUTH_HDR_PAT.matcher(o).replaceAll("$1[REDACTED]");
    }

    private static boolean saveToDownloads(Context ctx, String fn, byte[] data) {
        try {
            ContentValues cv = new ContentValues();
            cv.put(MediaStore.MediaColumns.DISPLAY_NAME, fn);
            cv.put(MediaStore.MediaColumns.MIME_TYPE, "text/plain");
            cv.put(MediaStore.MediaColumns.RELATIVE_PATH, Environment.DIRECTORY_DOWNLOADS);
            ContentResolver cr = ctx.getContentResolver();
            Uri uri = cr.insert(MediaStore.Downloads.EXTERNAL_CONTENT_URI, cv);
            if (uri == null) return false;
            try (OutputStream os = cr.openOutputStream(uri)) { if (os == null) return false; os.write(data); }
            return true;
        } catch (Throwable t) { Log.w(TAG, "Downloads save failed", t); return false; }
    }

    private static File writeShareFile(Context ctx, String fn, byte[] data) {
        try {
            File dir = ctx.getFilesDir();
            File[] old = dir.listFiles();
            if (old != null) for (File f : old) if (f.getName().startsWith("NU0VA_debug_") && f.getName().endsWith(".txt")) f.delete();
            File out = new File(dir, fn);
            try (FileOutputStream fos = new FileOutputStream(out)) { fos.write(data); }
            return out;
        } catch (Throwable t) { Log.e(TAG, "Share file write failed", t); return null; }
    }

    private static void shareOnMain(Context c, File f, String fn) { new Handler(Looper.getMainLooper()).post(new ShareTask(c, f, fn)); }
    private static final class ShareTask implements Runnable {
        private final Context mC; private final File mF; private final String mFn;
        ShareTask(Context c, File f, String fn) { mC = c; mF = f; mFn = fn; }
        @Override public void run() {
            try {
                Uri u = FileProvider.getUriForFile(mC, AUTHORITY, mF);
                Intent i = new Intent(Intent.ACTION_SEND).setType("text/plain")
                        .putExtra(Intent.EXTRA_STREAM, u).putExtra(Intent.EXTRA_SUBJECT, mFn)
                        .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                i.setClipData(ClipData.newRawUri(mFn, u));
                Intent ch = Intent.createChooser(i, str(mC, "unica_debug_log_share_title", "Share NU0VA debug log"))
                        .addFlags(Intent.FLAG_GRANT_READ_URI_PERMISSION);
                if (!(mC instanceof Activity)) ch.addFlags(Intent.FLAG_ACTIVITY_NEW_TASK);
                mC.startActivity(ch);
            } catch (Throwable t) { Log.e(TAG, "Share sheet failed", t); }
        }
    }

    private static void toast(Context c, String s) { new Handler(Looper.getMainLooper()).post(new ToastTask(c, s)); }
    private static final class ToastTask implements Runnable {
        private final Context mC; private final String mS;
        ToastTask(Context c, String s) { mC = c; mS = s; }
        @Override public void run() { try { Toast.makeText(mC.getApplicationContext(), mS, Toast.LENGTH_SHORT).show(); } catch (Throwable ignored) {} }
    }

    private static String str(Context c, String name, String fb) {
        try { int id = Utils.getResourceId("string", name); if (id != 0) return c.getString(id); } catch (Throwable ignored) {}
        return fb;
    }
    private static String prop(String k) {
        try { String v = SystemProperties.get(k, ""); return v == null || v.isEmpty() ? "(unset)" : v; } catch (Throwable t) { return "(err)"; }
    }
    private static String firstLine(String path) {
        try (BufferedReader br = new BufferedReader(new FileReader(path))) { String l = br.readLine(); return l == null ? "(empty)" : l.trim(); }
        catch (Throwable t) { return "(unreadable)"; }
    }
    private static String memSummary() {
        StringBuilder o = new StringBuilder();
        try (BufferedReader br = new BufferedReader(new FileReader("/proc/meminfo"))) {
            for (String l; (l = br.readLine()) != null; ) {
                if (l.startsWith("MemTotal:") || l.startsWith("MemAvailable:") || l.startsWith("SwapTotal:") || l.startsWith("SwapFree:")) {
                    if (o.length() > 0) o.append(" | ");
                    o.append(l.replaceAll("\\s+", " ").trim());
                }
            }
        } catch (Throwable t) { return "(unreadable)"; }
        return o.length() == 0 ? "(empty)" : o.toString();
    }
}
