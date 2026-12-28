#!/system/bin/sh
# Override Japan SKU (G82U8) camera sound enforcement set by /vendor/etc/init/hw/init.lynx.rc
# Keeps ro.boot.hardware.sku intact so FeliCa / Osaifu-Keitai continues working.
if command -v resetprop >/dev/null 2>&1; then
    resetprop audio.camerasound.force false
elif [ -x /data/adb/ksu/bin/resetprop ]; then
    /data/adb/ksu/bin/resetprop audio.camerasound.force false
elif [ -x /data/adb/ap/bin/resetprop ]; then
    /data/adb/ap/bin/resetprop audio.camerasound.force false
elif [ -x /data/adb/magisk/magisk ]; then
    /data/adb/magisk/magisk resetprop audio.camerasound.force false
fi
