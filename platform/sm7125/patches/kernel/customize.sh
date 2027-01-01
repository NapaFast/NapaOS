KERNEL_REPO="https://github.com/UN1CA/kernel_samsung_sm7125/releases/latest/download"
LOCAL_KSU_DIR="$SRC_DIR/target/$TARGET_CODENAME/kernel"

LOG "- Downloading base Valeryn boot image"
if [ -f "$WORK_DIR/kernel/boot.img" ]; then
    EVAL "rm -f \"$WORK_DIR/kernel/boot.img\""
fi
if [ -f "$WORK_DIR/kernel/dtbo.img" ]; then
    EVAL "rm -f \"$WORK_DIR/kernel/dtbo.img\""
fi

DOWNLOAD_FILE "$KERNEL_REPO/boot-$TARGET_CODENAME.img" "$WORK_DIR/kernel/boot.img"

if [ -f "$LOCAL_KSU_DIR/Image.gz" ] && [ -f "$LOCAL_KSU_DIR/dtb" ] && [ -f "$LOCAL_KSU_DIR/dtbo.img" ]; then
    LOG "- Injecting custom Valeryn-KSU kernel ($TARGET_CODENAME)"
    KSU_TMP="$(mktemp -d)"
    EVAL "unpack_bootimg --boot_img \"$WORK_DIR/kernel/boot.img\" --out \"$KSU_TMP\" --format=mkbootimg > \"$KSU_TMP/mkbootimg_args.txt\"" || exit 1
    cp -f "$LOCAL_KSU_DIR/Image.gz" "$KSU_TMP/kernel"
    cp -f "$LOCAL_KSU_DIR/dtb" "$KSU_TMP/dtb"
    # Rebuild boot.img preserving exact ramdisk, cmdline, header, offsets
    eval "mkbootimg $(cat "$KSU_TMP/mkbootimg_args.txt") -o \"$WORK_DIR/kernel/boot.img\"" || exit 1
    rm -rf "$KSU_TMP"
    cp -f "$LOCAL_KSU_DIR/dtbo.img" "$WORK_DIR/kernel/dtbo.img"
else
    DOWNLOAD_FILE "$KERNEL_REPO/dtbo-$TARGET_CODENAME.img" "$WORK_DIR/kernel/dtbo.img"
fi

unset KERNEL_REPO LOCAL_KSU_DIR KSU_TMP
