#!/system/bin/sh
SKIPUNZIP=0

ui_print "- Spoofing model as SM-X700 (Galaxy Tab S8)"
ui_print " "

set_perm_recursive $MODPATH 0 0 0755 0644
set_perm $MODPATH/service.sh 0 0 0755
