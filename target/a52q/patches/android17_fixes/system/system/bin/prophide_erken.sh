#!/system/bin/sh
# Set ro.boot.vbmeta.public_key_digest on post-fs before zygote caches Build.VBMETA_PUBLIC_KEY_DIGEST
rezetprop -n ro.boot.vbmeta.public_key_digest "$(dd if=/dev/block/by-name/vbmeta bs=1 skip=7864 count=1032 2> /dev/null | sha256sum -b)"
