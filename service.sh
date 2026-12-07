#!/system/bin/sh
MODDIR=${0%/*}
LOG="$MODDIR/last-boot.log"
exec >"$LOG" 2>&1
n=0
while [ "$(getprop sys.boot_completed)" != 1 ]; do
  n=$((n+1)); [ "$n" -lt 120 ] || { echo 'Boot completion timed out'; exit 1; }
  sleep 2
done
n=0
while [ "$n" -lt 3 ]; do
  [ ! -e "$MODDIR/disable" ] && [ ! -e "$MODDIR/remove" ] || exit 0
  if /system/bin/sh "$MODDIR/preferences.sh" apply; then
    echo 'Classic hands preferences applied'
    exit 0
  fi
  n=$((n+1)); sleep 5
done
echo 'Preferences failed after three attempts; use the Magisk Action button or ADB.'
exit 1
