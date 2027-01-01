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
