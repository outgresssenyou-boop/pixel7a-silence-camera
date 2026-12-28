ui_print "- Installing Silence Camera Sounds (Pixel 7a) v1.2"
ui_print "- Keeps SKU/FeliCa intact; disables audio.camerasound.force"
ui_print "- Silences camera/video UI sounds in /product/media/audio/ui"

set_perm_recursive "$MODPATH/system" 0 0 0755 0644
set_perm "$MODPATH/post-fs-data.sh" 0 0 0755
set_perm "$MODPATH/service.sh" 0 0 0755
