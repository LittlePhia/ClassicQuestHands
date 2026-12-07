# Install from the Magisk app or its CLI on a running headset.
[ "$BOOTMODE" = true ] || abort "! Install from the Magisk app or CLI, not recovery."
[ "$(getprop ro.build.version.incremental)" = 49845030443200410 ] || abort "! Unsupported firmware. This release targets Quest 1 v50 build 49845030443200410."
command -v oculuspreferences >/dev/null 2>&1 || abort "! oculuspreferences is unavailable."
set_perm "$MODPATH/service.sh" 0 0 0755
set_perm "$MODPATH/action.sh" 0 0 0755
set_perm "$MODPATH/uninstall.sh" 0 0 0755
set_perm "$MODPATH/preferences.sh" 0 0 0755
set_perm "$MODPATH/restore-once.sh" 0 0 0755
ui_print "- Applying classic hand preferences"
if /system/bin/sh "$MODPATH/preferences.sh" apply; then
  ui_print "- Preferences applied. Reboot to reload the home environment."
else
  ui_print "! Live write failed; the module will retry after boot."
fi
ui_print "- No system APKs or partitions replaced."
