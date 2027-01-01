#!/usr/bin/env bash
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/../../.." && pwd)"
TOOLS="$HOME/nu0va_tools"
SRC="$ROOT/unica/mods/settings/src/io/mesalabs/unica/settings/nu0va/Nu0vaSettingsHelper.java"
OUT_SMALI="$ROOT/unica/mods/settings/SecSettings.apk/smali_classes4"
TMP="$(mktemp -d)"
trap 'rm -rf "$TMP"' EXIT

mkdir -p "$TMP/stub/androidx/preference" "$TMP/stub_cls" "$TMP/cls" "$TMP/dex"
cat <<'STUB' > "$TMP/stub/androidx/preference/Preference.java"
package androidx.preference;
public class Preference {
    public void setSummary(CharSequence summary) {}
}
STUB

javac -nowarn -source 11 -target 11 -d "$TMP/stub_cls" "$TMP/stub/androidx/preference/Preference.java"
javac -nowarn -source 11 -target 11 -g:none -XDstringConcat=inline \
    -cp "$TOOLS/samsung_framework.jar:$TMP/stub_cls" \
    -d "$TMP/cls" "$SRC"

mapfile -t CLASSES < <(find "$TMP/cls" -name '*.class')
java -cp "$TOOLS/r8.jar" com.android.tools.r8.D8 \
    --release --min-api 34 \
    --lib "$TOOLS/samsung_framework.jar" \
    --classpath "$TMP/stub_cls" \
    --output "$TMP/dex" "${CLASSES[@]}"

rm -rf "$OUT_SMALI/io/mesalabs/unica/settings/nu0va"
java -cp "$ROOT/out/tools/bin/apktool.jar" com.android.tools.smali.baksmali.Main \
    d -o "$OUT_SMALI" "$TMP/dex/classes.dex"

find "$OUT_SMALI/io/mesalabs/unica/settings/nu0va" -name '*.smali' | sort
