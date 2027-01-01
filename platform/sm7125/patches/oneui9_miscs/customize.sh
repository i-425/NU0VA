UEVENTD="$WORK_DIR/system/system/etc/ueventd.rc"
if [ -f "$WORK_DIR/vendor/ueventd.rc" ] && [ -f "$UEVENTD" ] &&
        ! grep -qE '^[[:space:]]*import[[:space:]]+/vendor/ueventd\.rc([[:space:]]|$)' "$UEVENTD"; then
    LOG "- Restoring the stock vendor ueventd rules"
    sed -i '1i import /vendor/ueventd.rc' "$UEVENTD"
fi
unset UEVENTD

if [ -d "$WORK_DIR/product/overlay/SoftapOverlay" ] &&
        [ -f "$WORK_DIR/vendor/overlay/SoftapOverlay/SoftapOverlay.apk" ]; then
    DELETE_FROM_WORK_DIR "product" "overlay/SoftapOverlay"
fi

# Remove hardware-unsupported eSIM/LPA packages on non-eSIM devices
if [ "${TARGET_COMMON_SUPPORT_EMBEDDED_SIM:-false}" = "false" ]; then
    [ -d "$WORK_DIR/system/system/priv-app/EsimClient" ] && DELETE_FROM_WORK_DIR "system" "system/priv-app/EsimClient"
    [ -d "$WORK_DIR/system/system/priv-app/EuiccGoogle" ] && DELETE_FROM_WORK_DIR "system" "system/priv-app/EuiccGoogle"
    [ -d "$WORK_DIR/product/app/GoogleLpaOverlay" ] && DELETE_FROM_WORK_DIR "product" "app/GoogleLpaOverlay"
fi

# Ensure userdata is formattable on clean flash so init avoids fs_mgr_mount_all:M02R
FSTAB_DEF="$WORK_DIR/vendor/etc/fstab.default"
if [ -f "$FSTAB_DEF" ] && grep -q "check,,fileencryption=" "$FSTAB_DEF"; then
    LOG "- Restoring formattable flag on userdata in vendor/etc/fstab.default"
    sed -i "s|check,,fileencryption=|check,formattable,fileencryption=|" "$FSTAB_DEF"
fi
unset FSTAB_DEF
