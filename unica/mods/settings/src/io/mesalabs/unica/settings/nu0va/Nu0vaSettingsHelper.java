package io.mesalabs.unica.settings.nu0va;

import android.app.ActivityManager;
import android.app.AlertDialog;
import android.content.ContentResolver;
import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageManager;
import android.graphics.Typeface;
import android.os.Handler;
import android.os.Looper;
import android.os.Process;
import android.os.SystemProperties;
import android.provider.Settings;
import android.text.Editable;
import android.text.TextUtils;
import android.text.TextWatcher;
import android.util.Base64;
import android.util.TypedValue;
import android.view.View;
import android.view.ViewGroup;
import android.widget.ArrayAdapter;
import android.widget.Button;
import android.widget.CheckBox;
import android.widget.EditText;
import android.widget.LinearLayout;
import android.widget.ListView;
import android.widget.ScrollView;
import android.widget.Switch;
import android.widget.TextView;
import android.widget.Toast;
import androidx.preference.Preference;
import java.io.ByteArrayInputStream;
import java.lang.reflect.Method;
import java.security.cert.CertificateFactory;
import java.security.cert.X509Certificate;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Calendar;
import java.util.Collections;
import java.util.Comparator;
import java.util.Date;
import java.util.LinkedHashMap;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import java.util.regex.Matcher;
import java.util.regex.Pattern;

public final class Nu0vaSettingsHelper {
    private static final String KEY_KEYBOX = "unica_keybox_data";
    private static final String KEY_TARGET = "unica_trickystore_target";
    private static final String KEY_PATCH = "unica_trickystore_patch";
    private static final String PROP_PIF_VENDING = "persist.sys.unica.pif.vending";
    private static final Pattern DATE_PATTERN = Pattern.compile("^\\d{4}-\\d{2}(-\\d{2})?$");

    private static final String[] DEFAULT_TARGETS = new String[] {
        "android",
        "com.android.vending",
        "com.google.android.gsf",
        "com.google.android.gms",
        "com.google.android.contactkeys",
        "com.google.android.ims",
        "com.google.android.safetycore",
        "com.google.android.apps.walletnfcrel",
        "com.google.android.apps.nbu.paisa.user",
        "com.revolut.revolut!",
        "io.github.qwq233.keyattestation?",
        "io.github.vvb2060.keyattestation?",
        "io.github.vvb2060.mahoshojo?",
        "icu.nullptr.nativetest?",
        "com.reveny.nativecheck?",
        "com.zhenxi.hunter?",
        "com.android.nativetest?",
        "io.liankong.riskdetector?",
        "luna.safe.luna?",
        "com.eltavine.duckdetector?",
        "com.rem01gaming.disclosure?",
        "wu.keyChain.test?",
        "com.kikyps.crackme?",
        "com.chunqiunativecheck?"
    };

    private Nu0vaSettingsHelper() {}

    // ---------------- Animation Scale ----------------

    public static int getAnimationScaleIndex(Context ctx) {
        float v = 1.0f;
        try {
            v = Settings.Global.getFloat(ctx.getContentResolver(),
                    Settings.Global.WINDOW_ANIMATION_SCALE, 1.0f);
        } catch (Throwable ignored) {}
        if (Math.abs(v - 0.75f) < 0.05f) return 0;
        if (Math.abs(v - 0.85f) < 0.05f) return 1;
        return 2;
    }

    public static void setAnimationScale(Context ctx, String valueStr) {
        float v = 1.0f;
        try {
            v = Float.parseFloat(valueStr);
        } catch (Throwable ignored) {}
        ContentResolver cr = ctx.getContentResolver();
        Settings.Global.putFloat(cr, Settings.Global.WINDOW_ANIMATION_SCALE, v);
        Settings.Global.putFloat(cr, Settings.Global.TRANSITION_ANIMATION_SCALE, v);
        Settings.Global.putFloat(cr, Settings.Global.ANIMATOR_DURATION_SCALE, v);
        try {
            Class<?> wmg = Class.forName("android.view.WindowManagerGlobal");
            Object wm = wmg.getMethod("getWindowManagerService").invoke(null);
            if (wm != null) {
                Method m = wm.getClass().getMethod("setAnimationScales", float[].class);
                m.invoke(wm, (Object) new float[] { v, v, v });
            }
        } catch (Throwable ignored) {}
    }

    // ---------------- GMS & Play Store Restart ----------------

    public static void restartGms(Context ctx, boolean showToast) {
        try {
            ActivityManager am = (ActivityManager) ctx.getSystemService(Context.ACTIVITY_SERVICE);
            if (am != null) {
                am.forceStopPackage("com.android.vending");
                am.forceStopPackage("com.google.android.gms");
                List<ActivityManager.RunningAppProcessInfo> procs = am.getRunningAppProcesses();
                if (procs != null) {
                    for (ActivityManager.RunningAppProcessInfo p : procs) {
                        if ("com.google.android.gms.unstable".equals(p.processName)) {
                            Process.killProcess(p.pid);
                        }
                    }
                }
            }
            if (showToast) {
                Toast.makeText(ctx, "Restarted Play Services & Play Store", Toast.LENGTH_SHORT).show();
            }
        } catch (Throwable t) {
            if (showToast) {
                Toast.makeText(ctx, "Failed to restart Play Services", Toast.LENGTH_SHORT).show();
            }
        }
    }

    // ---------------- PIF Details + Play Store Spoof Toggle ----------------

    private static String getPifProp(String key) {
        String v = SystemProperties.get("persist.sys.pif." + key.toLowerCase(Locale.US), "");
        if (TextUtils.isEmpty(v)) {
            v = SystemProperties.get("persist.sys.pif." + key.toUpperCase(Locale.US), "");
        }
        return v;
    }

    public static CharSequence getPifSummary(Context ctx) {
        String model = getPifProp("model");
        String fp = getPifProp("fingerprint");
        if (TextUtils.isEmpty(model) && TextUtils.isEmpty(fp)) {
            return "No PIF profile loaded";
        }
        String patch = getPifProp("security_patch");
        String api = getPifProp("first_api_level");
        boolean vending = SystemProperties.getBoolean(PROP_PIF_VENDING, true);
        StringBuilder sb = new StringBuilder();
        sb.append(!TextUtils.isEmpty(model) ? model : "Custom PIF");
        if (!TextUtils.isEmpty(patch)) sb.append(" • ").append(patch);
        if (!TextUtils.isEmpty(api)) sb.append(" • API ").append(api);
        if (!vending) sb.append(" • Store off");
        return sb.toString();
    }

    public static void showPifDialog(final Context ctx, final Preference pref) {
        LinearLayout root = createDialogColumn(ctx);

        final Switch vendingSw = new Switch(ctx);
        vendingSw.setText("Spoof Play Store (com.android.vending)");
        vendingSw.setChecked(SystemProperties.getBoolean(PROP_PIF_VENDING, true));
        vendingSw.setPadding(0, dp(ctx, 4), 0, dp(ctx, 12));
        vendingSw.setOnCheckedChangeListener((btn, checked) -> {
            SystemProperties.set(PROP_PIF_VENDING, checked ? "true" : "false");
            restartGms(ctx, false);
            if (pref != null) pref.setSummary(getPifSummary(ctx));
            Toast.makeText(ctx,
                    checked ? "Play Store spoofing enabled" : "Play Store spoofing disabled",
                    Toast.LENGTH_SHORT).show();
        });
        root.addView(vendingSw);

        StringBuilder details = new StringBuilder();
        appendPropLine(details, "Model", getPifProp("model"));
        appendPropLine(details, "Brand", getPifProp("brand"));
        appendPropLine(details, "Manufacturer", getPifProp("manufacturer"));
        appendPropLine(details, "Device", getPifProp("device"));
        appendPropLine(details, "Product", getPifProp("product"));
        appendPropLine(details, "Build ID", getPifProp("id"));
        appendPropLine(details, "Security Patch", getPifProp("security_patch"));
        appendPropLine(details, "First API Level", getPifProp("first_api_level"));
        appendPropLine(details, "Fingerprint", getPifProp("fingerprint"));

        TextView tv = new TextView(ctx);
        tv.setText(details.length() > 0 ? details.toString().trim()
                : "No PIF properties are currently set.");
        tv.setTextIsSelectable(true);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        root.addView(tv);

        ScrollView sv = new ScrollView(ctx);
        sv.addView(root);
        new AlertDialog.Builder(ctx)
                .setTitle("PIF Profile Details")
                .setView(sv)
                .setPositiveButton("Close", null)
                .show();
    }

    private static void appendPropLine(StringBuilder sb, String label, String val) {
        if (!TextUtils.isEmpty(val)) {
            sb.append(label).append(": ").append(val).append("\n");
        }
    }

    // ---------------- Keybox Details ----------------

    public static CharSequence getKeyboxSummary(Context ctx) {
        String xml = Settings.Secure.getString(ctx.getContentResolver(), KEY_KEYBOX);
        if (TextUtils.isEmpty(xml)) {
            return "No keybox loaded";
        }
        List<String> algos = extractMatches(xml, "<Key\\s+algorithm=\"([^\"]+)\"");
        List<String> pems = extractMatches(xml, "-----BEGIN CERTIFICATE-----(.*?)-----END CERTIFICATE-----");
        String algoStr = algos.isEmpty() ? "Loaded"
                : TextUtils.join("/", upperList(algos));
        StringBuilder sb = new StringBuilder(algoStr);
        sb.append(" • ").append(pems.size()).append(" certs");
        if (!pems.isEmpty()) {
            X509Certificate c = parseCert(pems.get(0));
            if (c != null) {
                SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd", Locale.US);
                boolean expired = c.getNotAfter().before(new Date());
                sb.append(expired ? " • Expired " : " • Valid until ")
                  .append(sdf.format(c.getNotAfter()));
            }
        }
        return sb.toString();
    }

    public static void showKeyboxDialog(Context ctx) {
        String xml = Settings.Secure.getString(ctx.getContentResolver(), KEY_KEYBOX);
        StringBuilder sb = new StringBuilder();
        if (TextUtils.isEmpty(xml)) {
            sb.append("No keybox XML is currently imported.");
        } else {
            List<String> devs = extractMatches(xml, "DeviceID=\"([^\"]+)\"");
            List<String> algos = extractMatches(xml, "<Key\\s+algorithm=\"([^\"]+)\"");
            List<String> pems = extractMatches(xml, "-----BEGIN CERTIFICATE-----(.*?)-----END CERTIFICATE-----");
            sb.append("Device ID: ").append(devs.isEmpty() ? "Unknown" : devs.get(0)).append("\n");
            sb.append("Algorithms: ").append(algos.isEmpty() ? "Unknown" : TextUtils.join(", ", upperList(algos))).append("\n");
            sb.append("Certificates: ").append(pems.size()).append("\n");
            if (!pems.isEmpty()) {
                X509Certificate leaf = parseCert(pems.get(0));
                if (leaf != null) {
                    SimpleDateFormat sdf = new SimpleDateFormat("yyyy-MM-dd HH:mm 'UTC'", Locale.US);
                    boolean expired = leaf.getNotAfter().before(new Date());
                    sb.append("\nLeaf Subject: ").append(leaf.getSubjectX500Principal().getName()).append("\n");
                    sb.append("Issuer: ").append(leaf.getIssuerX500Principal().getName()).append("\n");
                    sb.append("Valid From: ").append(sdf.format(leaf.getNotBefore())).append("\n");
                    sb.append("Valid Until: ").append(sdf.format(leaf.getNotAfter())).append("\n");
                    sb.append("Status: ").append(expired ? "EXPIRED" : "Active (within validity window)").append("\n");
                    try {
                        String rawAscii = new String(leaf.getEncoded(), "ISO-8859-1");
                        if (rawAscii.contains("Droid CA")) {
                            sb.append("Provisioning: RKP (Google Droid CA)\n");
                        } else {
                            sb.append("Provisioning: Factory / Standard\n");
                        }
                    } catch (Throwable ignored) {}
                }
            }
        }

        TextView tv = new TextView(ctx);
        int p = dp(ctx, 20);
        tv.setPadding(p, dp(ctx, 12), p, dp(ctx, 8));
        tv.setText(sb.toString().trim());
        tv.setTextIsSelectable(true);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 13f);
        ScrollView sv = new ScrollView(ctx);
        sv.addView(tv);
        new AlertDialog.Builder(ctx)
                .setTitle("Keybox Details")
                .setView(sv)
                .setPositiveButton("Close", null)
                .show();
    }

    private static List<String> extractMatches(String text, String regex) {
        List<String> out = new ArrayList<>();
        Matcher m = Pattern.compile(regex, Pattern.DOTALL).matcher(text);
        while (m.find()) {
            out.add(m.group(1).trim());
        }
        return out;
    }

    private static List<String> upperList(List<String> in) {
        List<String> out = new ArrayList<>();
        for (String s : in) out.add(s.toUpperCase(Locale.US));
        return out;
    }

    private static X509Certificate parseCert(String b64Body) {
        try {
            byte[] der = Base64.decode(b64Body.replaceAll("\\s+", ""), Base64.DEFAULT);
            CertificateFactory cf = CertificateFactory.getInstance("X.509");
            return (X509Certificate) cf.generateCertificate(new ByteArrayInputStream(der));
        } catch (Throwable t) {
            return null;
        }
    }

    // ---------------- Manual Security Patch Date ----------------

    private static Map<String, String> parsePatchMap(String raw) {
        Map<String, String> map = new LinkedHashMap<>();
        if (TextUtils.isEmpty(raw)) return map;
        for (String line : raw.split("\n")) {
            String t = line.trim();
            int eq = t.indexOf('=');
            if (eq > 0 && !t.startsWith("#")) {
                String k = t.substring(0, eq).trim().toLowerCase(Locale.US);
                String v = t.substring(eq + 1).trim();
                if (!TextUtils.isEmpty(v)) map.put(k, v);
            }
        }
        return map;
    }

    public static CharSequence getPatchSummary(Context ctx) {
        Map<String, String> map = parsePatchMap(
                Settings.Secure.getString(ctx.getContentResolver(), KEY_PATCH));
        if (map.isEmpty()) return "Auto (matches PIF / system)";
        if (map.containsKey("all") && map.size() == 1) {
            return "All: " + map.get("all");
        }
        List<String> parts = new ArrayList<>();
        if (map.containsKey("all")) parts.add("All: " + map.get("all"));
        if (map.containsKey("system")) parts.add("Sys: " + map.get("system"));
        if (map.containsKey("boot")) parts.add("Boot: " + map.get("boot"));
        if (map.containsKey("vendor")) parts.add("Ven: " + map.get("vendor"));
        return parts.isEmpty() ? "Custom" : TextUtils.join(" • ", parts);
    }

    public static void showPatchDialog(final Context ctx, final Preference pref) {
        Map<String, String> cur = parsePatchMap(
                Settings.Secure.getString(ctx.getContentResolver(), KEY_PATCH));
        LinearLayout root = createDialogColumn(ctx);

        TextView hint = new TextView(ctx);
        hint.setText("Format: YYYY-MM-DD (e.g. 2026-12-05). Leave blank for Auto. Saving restarts Play Services automatically.");
        hint.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        hint.setPadding(0, 0, 0, dp(ctx, 10));
        root.addView(hint);

        final EditText etAll = addLabeledField(ctx, root, "All (Global override)", cur.get("all"), "YYYY-MM-DD");
        final EditText etSys = addLabeledField(ctx, root, "System (optional)", cur.get("system"), "Leave blank to use All");
        final EditText etBoot = addLabeledField(ctx, root, "Boot (optional)", cur.get("boot"), "Leave blank to use All");
        final EditText etVen = addLabeledField(ctx, root, "Vendor (optional)", cur.get("vendor"), "Leave blank to use All");

        Button fillBtn = new Button(ctx);
        fillBtn.setText("Fill Current Month");
        fillBtn.setOnClickListener(v -> {
            Calendar cal = Calendar.getInstance();
            String todayPatch = String.format(Locale.US, "%04d-%02d-05",
                    cal.get(Calendar.YEAR), cal.get(Calendar.MONTH) + 1);
            etAll.setText(todayPatch);
        });
        root.addView(fillBtn);

        ScrollView sv = new ScrollView(ctx);
        sv.addView(root);

        final AlertDialog dlg = new AlertDialog.Builder(ctx)
                .setTitle("Security Patch Date")
                .setView(sv)
                .setPositiveButton("Save", null)
                .setNeutralButton("Auto (Reset)", (d, w) -> {
                    Settings.Secure.putString(ctx.getContentResolver(), KEY_PATCH, null);
                    if (pref != null) pref.setSummary(getPatchSummary(ctx));
                    Toast.makeText(ctx, "Security patch reset to Auto", Toast.LENGTH_SHORT).show();
                })
                .setNegativeButton("Cancel", null)
                .create();

        dlg.setOnShowListener(di -> dlg.getButton(AlertDialog.BUTTON_POSITIVE).setOnClickListener(v -> {
            String a = etAll.getText().toString().trim();
            String s = etSys.getText().toString().trim();
            String b = etBoot.getText().toString().trim();
            String vn = etVen.getText().toString().trim();
            if (!isValidPatchOrEmpty(a) || !isValidPatchOrEmpty(s)
                    || !isValidPatchOrEmpty(b) || !isValidPatchOrEmpty(vn)) {
                Toast.makeText(ctx, "Use YYYY-MM-DD (e.g. 2026-12-05)", Toast.LENGTH_SHORT).show();
                return;
            }
            StringBuilder out = new StringBuilder();
            if (!a.isEmpty()) out.append("all=").append(a).append("\n");
            if (!s.isEmpty()) out.append("system=").append(s).append("\n");
            if (!b.isEmpty()) out.append("boot=").append(b).append("\n");
            if (!vn.isEmpty()) out.append("vendor=").append(vn).append("\n");
            String val = out.toString().trim();
            Settings.Secure.putString(ctx.getContentResolver(), KEY_PATCH, val.isEmpty() ? null : val);
            if (pref != null) pref.setSummary(getPatchSummary(ctx));
            Toast.makeText(ctx, val.isEmpty() ? "Security patch set to Auto" : "Security patch updated",
                    Toast.LENGTH_SHORT).show();
            dlg.dismiss();
        }));
        dlg.show();
    }

    private static boolean isValidPatchOrEmpty(String s) {
        return s.isEmpty() || DATE_PATTERN.matcher(s).matches();
    }

    // ---------------- Searchable Target Apps Picker ----------------

    private static Map<String, String> parseTargets(String raw) {
        Map<String, String> map = new LinkedHashMap<>();
        String src = TextUtils.isEmpty(raw) ? TextUtils.join("\n", DEFAULT_TARGETS) : raw;
        for (String line : src.split("\n")) {
            String t = line.trim();
            if (t.isEmpty() || t.startsWith("#")) continue;
            char last = t.charAt(t.length() - 1);
            if (last == '!' || last == '?' || last == '-') {
                String pkg = t.substring(0, t.length() - 1).trim();
                if (!pkg.isEmpty()) map.put(pkg, String.valueOf(last));
            } else {
                map.put(t, "");
            }
        }
        return map;
    }

    public static CharSequence getTargetsSummary(Context ctx) {
        String raw = Settings.Secure.getString(ctx.getContentResolver(), KEY_TARGET);
        boolean isDefault = TextUtils.isEmpty(raw);
        Map<String, String> map = parseTargets(raw);
        return (isDefault ? "Default (" : "Custom (") + map.size() + " targets)";
    }

    private static final class AppRow {
        final String label;
        final String pkg;
        final boolean isSystem;

        AppRow(String label, String pkg, boolean isSystem) {
            this.label = label;
            this.pkg = pkg;
            this.isSystem = isSystem;
        }
    }

    public static void showTargetsDialog(final Context ctx, final Preference pref) {
        final Map<String, String> active = parseTargets(
                Settings.Secure.getString(ctx.getContentResolver(), KEY_TARGET));
        final List<AppRow> allRows = new ArrayList<>();
        final List<AppRow> visibleRows = new ArrayList<>();

        LinearLayout root = createDialogColumn(ctx);

        TextView legend = new TextView(ctx);
        legend.setText("Tap an app to cycle: Off → Auto → Leaf (?) → Generate (!) → Skip (-)");
        legend.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
        legend.setPadding(0, 0, 0, dp(ctx, 8));
        root.addView(legend);

        final EditText search = new EditText(ctx);
        search.setHint("Search apps or package name…");
        search.setSingleLine(true);
        root.addView(search);

        final CheckBox showSys = new CheckBox(ctx);
        showSys.setText("Show all system apps");
        showSys.setChecked(false);
        root.addView(showSys);

        final ListView listView = new ListView(ctx);
        listView.setLayoutParams(new LinearLayout.LayoutParams(
                ViewGroup.LayoutParams.MATCH_PARENT, dp(ctx, 360)));
        root.addView(listView);

        final ArrayAdapter<AppRow> adapter = new ArrayAdapter<AppRow>(
                ctx, android.R.layout.simple_list_item_2, android.R.id.text1, visibleRows) {
            @Override
            public View getView(int position, View convertView, ViewGroup parent) {
                View v = super.getView(position, convertView, parent);
                AppRow row = visibleRows.get(position);
                TextView t1 = v.findViewById(android.R.id.text1);
                TextView t2 = v.findViewById(android.R.id.text2);
                String mode = active.get(row.pkg);
                String badge = formatModeBadge(mode);
                t1.setText(row.label + "   " + badge);
                t1.setTypeface(null, mode != null ? Typeface.BOLD : Typeface.NORMAL);
                t2.setText(row.pkg);
                t2.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12f);
                return v;
            }
        };
        listView.setAdapter(adapter);

        final Runnable applyFilter = () -> {
            String q = search.getText().toString().trim().toLowerCase(Locale.US);
            boolean incSys = showSys.isChecked();
            visibleRows.clear();
            for (AppRow r : allRows) {
                boolean targeted = active.containsKey(r.pkg);
                if (!targeted && r.isSystem && !incSys && q.isEmpty()) continue;
                if (!q.isEmpty()
                        && !r.label.toLowerCase(Locale.US).contains(q)
                        && !r.pkg.toLowerCase(Locale.US).contains(q)) {
                    continue;
                }
                visibleRows.add(r);
            }
            Collections.sort(visibleRows, new Comparator<AppRow>() {
                @Override
                public int compare(AppRow a, AppRow b) {
                    boolean ta = active.containsKey(a.pkg);
                    boolean tb = active.containsKey(b.pkg);
                    if (ta != tb) return ta ? -1 : 1;
                    return a.label.compareToIgnoreCase(b.label);
                }
            });
            adapter.notifyDataSetChanged();
        };

        listView.setOnItemClickListener((parent, view, pos, id) -> {
            AppRow row = visibleRows.get(pos);
            String curMode = active.get(row.pkg);
            if (curMode == null) active.put(row.pkg, "");
            else if (curMode.isEmpty()) active.put(row.pkg, "?");
            else if ("?".equals(curMode)) active.put(row.pkg, "!");
            else if ("!".equals(curMode)) active.put(row.pkg, "-");
            else active.remove(row.pkg);
            adapter.notifyDataSetChanged();
        });

        search.addTextChangedListener(new TextWatcher() {
            @Override public void beforeTextChanged(CharSequence s, int a, int b, int c) {}
            @Override public void onTextChanged(CharSequence s, int a, int b, int c) { applyFilter.run(); }
            @Override public void afterTextChanged(Editable s) {}
        });
        showSys.setOnCheckedChangeListener((b, c) -> applyFilter.run());

        AlertDialog dlg = new AlertDialog.Builder(ctx)
                .setTitle("TrickyStore Target Apps")
                .setView(root)
                .setPositiveButton("Save", (d, w) -> {
                    StringBuilder out = new StringBuilder();
                    for (Map.Entry<String, String> e : active.entrySet()) {
                        out.append(e.getKey()).append(e.getValue()).append("\n");
                    }
                    Settings.Secure.putString(ctx.getContentResolver(), KEY_TARGET, out.toString().trim());
                    if (pref != null) pref.setSummary(getTargetsSummary(ctx));
                    Toast.makeText(ctx, "Target apps saved (" + active.size() + ")", Toast.LENGTH_SHORT).show();
                })
                .setNeutralButton("Reset Defaults", (d, w) -> {
                    Settings.Secure.putString(ctx.getContentResolver(), KEY_TARGET, null);
                    if (pref != null) pref.setSummary(getTargetsSummary(ctx));
                    Toast.makeText(ctx, "Target apps reset to defaults", Toast.LENGTH_SHORT).show();
                })
                .setNegativeButton("Cancel", null)
                .create();
        dlg.show();

        final Handler main = new Handler(Looper.getMainLooper());
        new Thread(() -> {
            PackageManager pm = ctx.getPackageManager();
            List<ApplicationInfo> apps = pm.getInstalledApplications(0);
            Set<String> seen = new LinkedHashSet<>();
            List<AppRow> loaded = new ArrayList<>();
            for (ApplicationInfo ai : apps) {
                seen.add(ai.packageName);
                CharSequence lbl = ai.loadLabel(pm);
                String name = TextUtils.isEmpty(lbl) ? ai.packageName : lbl.toString();
                boolean sys = (ai.flags & ApplicationInfo.FLAG_SYSTEM) != 0;
                loaded.add(new AppRow(name, ai.packageName, sys));
            }
            for (String pkg : active.keySet()) {
                if (!seen.contains(pkg)) {
                    loaded.add(new AppRow(pkg, pkg, true));
                }
            }
            main.post(() -> {
                allRows.clear();
                allRows.addAll(loaded);
                applyFilter.run();
            });
        }).start();
    }

    private static String formatModeBadge(String mode) {
        if (mode == null) return "[OFF]";
        if (mode.isEmpty()) return "[AUTO]";
        if ("?".equals(mode)) return "[LEAF ?]";
        if ("!".equals(mode)) return "[GEN !]";
        if ("-".equals(mode)) return "[SKIP -]";
        return "[" + mode + "]";
    }

    // ---------------- Layout Helpers ----------------

    private static LinearLayout createDialogColumn(Context ctx) {
        LinearLayout ll = new LinearLayout(ctx);
        ll.setOrientation(LinearLayout.VERTICAL);
        int p = dp(ctx, 20);
        ll.setPadding(p, dp(ctx, 12), p, dp(ctx, 8));
        return ll;
    }

    private static EditText addLabeledField(Context ctx, LinearLayout parent,
            String label, String initial, String hint) {
        TextView tv = new TextView(ctx);
        tv.setText(label);
        tv.setTextSize(TypedValue.COMPLEX_UNIT_SP, 12.5f);
        tv.setTypeface(null, Typeface.BOLD);
        parent.addView(tv);

        EditText et = new EditText(ctx);
        et.setSingleLine(true);
        et.setHint(hint);
        if (!TextUtils.isEmpty(initial)) et.setText(initial);
        parent.addView(et);
        return et;
    }

    private static int dp(Context ctx, int v) {
        return (int) TypedValue.applyDimension(
                TypedValue.COMPLEX_UNIT_DIP, v, ctx.getResources().getDisplayMetrics());
    }
}
