# shellcheck disable=SC2034
SKIPUNZIP=1

if ! $ROM_IS_OFFICIAL; then
    LOG "\033[0;33m! Build is not official. Skipping\033[0m"
    return 0
fi

ADD_TO_WORK_DIR "$MODPATH" "system" "." 0 0 755 "u:object_r:system_file:s0"

LOG "- Patching /system/system/etc/security/otacerts.zip"
EVAL "rm \"$WORK_DIR/system/system/etc/security/otacerts.zip\""
EVAL "cd \"$SRC_DIR\"; zip -q \"$WORK_DIR/system/system/etc/security/otacerts.zip\" \"./security/unica_ota.x509.pem\""

DECODE_APK "system" "system/priv-app/ChoiDujour/ChoiDujour.apk"

LOG "- Patching ChoiDujour URLs, unofficial dialog guard, and NU0VA branding"
python3 - "$APKTOOL_DIR/system/priv-app/ChoiDujour/ChoiDujour.apk" <<'PYEOF' || ABORT "Failed to patch ChoiDujour.apk"
import glob, os, re, sys

apk_dir = sys.argv[1]
MANIFEST_URL = "https://raw.githubusercontent.com/i-425/NU0VA/refs/heads/seventeen-a72q/ota/manifest.json"
CHANGELOG_BASE = "https://raw.githubusercontent.com/i-425/NU0VA/refs/heads/seventeen-a72q/ota/changelogs/"

PATCHES = [
    ("smali/t81.smali", "0x5c18d66cd5d38297L", MANIFEST_URL),
    ("smali/org/lineageos/updater/UpdatesCheckReceiver.smali", "0x5c18d66cd5d38297L", MANIFEST_URL),
    ("smali/io/mesalabs/choidujour/activity/WhatsNewActivity.smali", "0x5c18db24d5d38297L", CHANGELOG_BASE),
]

for rel, hex_id, new_url in PATCHES:
    path = os.path.join(apk_dir, rel)
    txt = open(path, encoding="utf-8").read()
    pat = re.compile(
        r'([ \t]*)const-wide(?:/\w+)?\s+([vp]\d+),\s+' + re.escape(hex_id) + r'[^\n]*\n'
        r'((?:[ \t]*(?:\.line[^\n]*|:try_start_\d+)?\n)*)'
        r'[ \t]*invoke-static\s+\{\2,\s*[vp]\d+\},\s*Lpj;->p\(J\)Ljava/lang/String;\n'
        r'(?:[ \t]*(?:\.line[^\n]*)?\n)*'
        r'[ \t]*move-result-object\s+([vp]\d+)'
    )
    new_txt, count = pat.subn(lambda m: f'{m.group(3)}{m.group(1)}const-string {m.group(4)}, "{new_url}"', txt)
    if count != 1:
        raise RuntimeError(f"Expected 1 match for {hex_id} in {rel}, got {count}")
    open(path, "w", encoding="utf-8", newline="\n").write(new_txt)

# Prevent false "unofficial build" dialog in HomeActivity.H when o81.e() is empty
home_path = os.path.join(apk_dir, "smali/io/mesalabs/choidujour/activity/HomeActivity.smali")
home_txt = open(home_path, encoding="utf-8").read()
home_pat = re.compile(
    r'(invoke-static\s+\{p1\},\s*Landroid/text/TextUtils;->isEmpty\(Ljava/lang/CharSequence;\)Z\n'
    r'(?:[ \t]*(?:\.line[^\n]*)?\n)*'
    r'[ \t]*move-result\s+p2\n'
    r'(?:[ \t]*(?:\.line[^\n]*)?\n)*)'
    r'([ \t]*)if-eqz\s+p2,\s+(:cond_\d+)'
)
home_new, home_count = home_pat.subn(r'\1\2goto \3', home_txt)
if home_count != 1:
    raise RuntimeError(f"Expected 1 unofficial-dialog branch in HomeActivity.smali, got {home_count}")
open(home_path, "w", encoding="utf-8", newline="\n").write(home_new)

# Force Accept-Encoding: identity on HEAD probes in qz.smali so tiny JSON/txt files never fail gzip size checks
qz_path = os.path.join(apk_dir, "smali/qz.smali")
qz_txt = open(qz_path, encoding="utf-8").read()
qz_pat = re.compile(
    r'([ \t]*)invoke-virtual\s+\{(v\d+),\s*v\d+\},\s*Ljava/net/HttpURLConnection;->setRequestMethod\(Ljava/lang/String;\)V\n'
    r'((?:[ \t]*(?:\.line[^\n]*)?\n)*'
    r'[ \t]*invoke-virtual\s+\{\2,\s*v\d+\},\s*Ljava/net/HttpURLConnection;->setInstanceFollowRedirects\(Z\)V\n)'
)
qz_new, qz_count = qz_pat.subn(
    lambda m: f'{m.group(0)}\n{m.group(1)}invoke-static {{{m.group(2)}}}, Lqz;->b(Ljava/net/HttpURLConnection;)V\n',
    qz_txt,
)
if qz_count != 1:
    raise RuntimeError(f"Expected 1 HEAD probe in qz.smali, got {qz_count}")
helper = """
.method private static b(Ljava/net/HttpURLConnection;)V
    .locals 2

    const-string v0, "Accept-Encoding"

    const-string v1, "identity"

    invoke-virtual {p0, v0, v1}, Ljava/net/URLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
"""
if "# virtual methods" not in qz_new:
    raise RuntimeError("Missing # virtual methods marker in qz.smali")
qz_new = qz_new.replace("# virtual methods", helper + "\n# virtual methods", 1)
open(qz_path, "w", encoding="utf-8", newline="\n").write(qz_new)

for path in glob.glob(os.path.join(apk_dir, "res", "values*", "strings.xml")):
    txt = open(path, encoding="utf-8").read()
    new_txt = re.sub(
        r'(<string\b[^>]*>)(.*?)(</string>)',
        lambda m: m.group(1) + m.group(2).replace("UN1CA", "NU0VA") + m.group(3),
        txt,
        flags=re.S,
    )
    if new_txt != txt:
        open(path, "w", encoding="utf-8", newline="\n").write(new_txt)
PYEOF

DECODE_APK "system" "system/priv-app/SecSettings/SecSettings.apk"

APPLY_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
    "$MODPATH/suggestions/SecSettings.apk/0001-Launch-UN1CA-Updates-from-suggestions.patch"

# Disable stock OTA references (removed in One UI 9)
if grep -q "isOTAUpgradeAllowed(Landroid/content/Context;)Z" \
        "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/smali_classes3/com/samsung/android/settings/softwareupdate/SoftwareUpdateUtils.smali"; then
    SMALI_PATCH "system" "system/priv-app/SecSettings/SecSettings.apk" \
        "smali_classes3/com/samsung/android/settings/softwareupdate/SoftwareUpdateUtils.smali" "return" \
        "isOTAUpgradeAllowed(Landroid/content/Context;)Z" "false"
fi

# Dynamically patch SecSettings
# - Add missing/non-xml files in place
# - Patch existing files
#   - Use the first line of the file to tell sed how to apply the rest of the content
#   - Exception made for files under *res/values* where the "resources" tag gets nuked
while IFS= read -r f; do
    f="${f//$MODPATH\/SecSettings.apk\//}"

    if [ ! -f "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f" ] || \
            [[ "$f" != *".xml" ]]; then
        LOG "- Adding \"$f\" to /system/system/priv-app/SecSettings.apk"
        EVAL "mkdir -p \"$(dirname "$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f")\""
        EVAL "cp -a \"$MODPATH/SecSettings.apk/${f//\$/\\$}\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/${f//\$/\\$}\""
    else
        LOG "- Patching \"$f\" in /system/system/priv-app/SecSettings.apk"
        if [[ "$f" == *"res/values"* ]]; then
            PATCH_INST="/<\/resources>/i"
            CONTENT="$(sed -e "/?xml/d" -e "/resources>/d" "$MODPATH/SecSettings.apk/$f")"
        else
            PATCH_INST="$(head -n 1 "$MODPATH/SecSettings.apk/$f")"
            CONTENT="$(tail -n +2 "$MODPATH/SecSettings.apk/$f")"
        fi
        CONTENT="$(sed -e "s/\"/\\\\\"/g" -e "s/\\$/\\\\$/g" -e "s/ /\\\ /g" -e "s/\\\\n/\\\\\\\\\n/g" <<< "$CONTENT")"
        CONTENT="$(sed -E ':a;N;$!ba;s/\r{0,1}\n/\\n/g' <<< "$CONTENT")"
        EVAL "sed -i \"$PATCH_INST $CONTENT\" \"$APKTOOL_DIR/system/priv-app/SecSettings/SecSettings.apk/$f\""
    fi
done < <(find "$MODPATH/SecSettings.apk" -type f)

unset PATCH_INST CONTENT
