# Replace ACH ringtones/notifications with clean non-ACH Samsung One UI audio for a52q
if ! $TARGET_AUDIO_SUPPORT_ACH_RINGTONE; then
    DELETE_FROM_WORK_DIR "system" "system/media/audio/notifications"
    DELETE_FROM_WORK_DIR "system" "system/media/audio/ringtones"
    ADD_TO_WORK_DIR "a56xnaxx" "system" "system/etc/ringtones_count_list.txt" 0 0 644 "u:object_r:system_file:s0"
    ADD_TO_WORK_DIR "a56xnaxx" "system" "system/media/audio/notifications" 0 0 755 "u:object_r:system_file:s0"
    ADD_TO_WORK_DIR "a56xnaxx" "system" "system/media/audio/ringtones" 0 0 755 "u:object_r:system_file:s0"
fi

# Remove Qualcomm S23 QAIOR Screen Understanding debug/sample apps from app drawer
DELETE_FROM_WORK_DIR "system" "system/system_ext/priv-app/QaiorScreenUnderstandingService"
DELETE_FROM_WORK_DIR "system" "system/system_ext/priv-app/screenunderstanding"

# Remove dead DualDAR binaries (keeping 64-bit libknox_filemanager.so)
DELETE_FROM_WORK_DIR "system" "system/bin/dualdard"
DELETE_FROM_WORK_DIR "system" "system/etc/init/dualdard.rc"
DELETE_FROM_WORK_DIR "system" "system/lib/libdualdar.so"
DELETE_FROM_WORK_DIR "system" "system/lib64/libdualdar.so"
DELETE_FROM_WORK_DIR "system" "system/lib/libknox_filemanager.so"
