LOG_STEP_IN "- Integrating Nu0va Attestation Engine"

DECODE_APK "system" "system/framework/framework.jar"
DECODE_APK "system" "system/framework/services.jar"

NU0VA_FW_DIR="$APKTOOL_DIR/system/framework/framework.jar"
NU0VA_SV_DIR="$APKTOOL_DIR/system/framework/services.jar"

mkdir -p "$NU0VA_FW_DIR/smali_classes7" "$NU0VA_SV_DIR/smali_classes2"
cp -r "$MODPATH/nu0va_smali/framework/io" "$NU0VA_FW_DIR/smali_classes7/"
cp -r "$MODPATH/nu0va_smali/services/io" "$NU0VA_SV_DIR/smali_classes2/"

NU0VA_SVC_CTX="$WORK_DIR/system/system/etc/selinux/plat_service_contexts"
if ! grep -q "^nu0va_spoof[[:space:]]" "$NU0VA_SVC_CTX"; then
    printf 'nu0va_spoof                               u:object_r:sec_key_att_app_id_provider_service:s0\n' >> "$NU0VA_SVC_CTX"
fi

python3 - "$NU0VA_FW_DIR" "$NU0VA_SV_DIR" <<'PY'
import glob, sys
fw, sv = sys.argv[1], sys.argv[2]

spi = glob.glob(fw + "/smali*/android/security/keystore2/AndroidKeyStoreKeyPairGeneratorSpi.smali")[0]
s = open(spi).read()
old = "    invoke-virtual/range {v4 .. v9}, Landroid/security/KeyStoreSecurityLevel;->generateKey(Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;"
new = "    move v3, v0\n\n    invoke-static/range {v3 .. v9}, Lio/mesalabs/unica/nu0va/Nu0vaAttestationClient;->onGenerateKey(ILandroid/security/KeyStoreSecurityLevel;Landroid/system/keystore2/KeyDescriptor;Landroid/system/keystore2/KeyDescriptor;Ljava/util/Collection;I[B)Landroid/system/keystore2/KeyMetadata;"
if "Nu0vaAttestationClient;->onGenerateKey" not in s:
    assert old in s, "SPI generateKey hook anchor not found"
    open(spi, "w").write(s.replace(old, new, 1))

ss = glob.glob(sv + "/smali*/com/android/server/SystemServer.smali")[0]
t = open(ss).read()
anchor = "    invoke-virtual {v0}, Lcom/android/server/SystemServiceManager;->updateOtherServicesStartIndex()V"
inject = anchor + "\n\n    const-class v5, Lio/mesalabs/unica/nu0va/Nu0vaSpoofManagerService;\n\n    invoke-virtual {v0, v5}, Lcom/android/server/SystemServiceManager;->startService(Ljava/lang/Class;)Lcom/android/server/SystemService;"
if "Nu0vaSpoofManagerService" not in t:
    assert anchor in t, "SystemServer hook anchor not found"
    open(ss, "w").write(t.replace(anchor, inject, 1))
PY

LOG_STEP_OUT
unset NU0VA_FW_DIR NU0VA_SV_DIR NU0VA_SVC_CTX
