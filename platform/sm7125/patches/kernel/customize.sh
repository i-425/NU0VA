KERNEL_REPO="https://github.com/i-425/NU0VA/releases/download/kernel-4.14.357-v2"

LOG "- Downloading Valeryn kernel"
if [ -f "$WORK_DIR/kernel/boot.img" ]; then
    EVAL "rm -f \"$WORK_DIR/kernel/boot.img\""
fi
if [ -f "$WORK_DIR/kernel/dtbo.img" ]; then
    EVAL "rm -f \"$WORK_DIR/kernel/dtbo.img\""
fi

DOWNLOAD_FILE "$KERNEL_REPO/boot-$TARGET_CODENAME.img" "$WORK_DIR/kernel/boot.img"
DOWNLOAD_FILE "$KERNEL_REPO/dtbo-$TARGET_CODENAME.img" "$WORK_DIR/kernel/dtbo.img"

unset KERNEL_REPO
