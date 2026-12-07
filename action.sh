#!/system/bin/sh
MODDIR=${0%/*}
[ ! -e "$MODDIR/disable" ] && [ ! -e "$MODDIR/remove" ] || { echo 'Enable the module first.'; exit 1; }
/system/bin/sh "$MODDIR/preferences.sh" apply || { echo 'Preference write failed.'; exit 1; }
echo 'Classic hands preferences applied. Reboot if needed.'
