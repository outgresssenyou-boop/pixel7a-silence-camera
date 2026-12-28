#!/system/bin/sh
# /vendor/etc/init/hw/init.lynx.rc runs `on property:ro.boot.hardware.sku=G82U8`
# AFTER post-fs-data and sets audio.camerasound.force=true.
# Override it in service.sh (late_start), after that init trigger and ~5s before AudioService ctor.
run_resetprop() {
    if command -v resetprop >/dev/null 2>&1; then
        resetprop "$@"
    elif [ -x /data/adb/ksu/bin/resetprop ]; then
        /data/adb/ksu/bin/resetprop "$@"
    elif [ -x /data/adb/ap/bin/resetprop ]; then
        /data/adb/ap/bin/resetprop "$@"
    elif [ -x /data/adb/magisk/magisk ]; then
        /data/adb/magisk/magisk resetprop "$@"
    fi
}

run_resetprop audio.camerasound.force false
for i in 1 2 3 4 5; do
    if [ "$(getprop audio.camerasound.force)" != "false" ]; then
        run_resetprop audio.camerasound.force false
    fi
    sleep 0.5
done
