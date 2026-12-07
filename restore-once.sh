#!/system/bin/sh
# This one-shot script is copied into service.d only during module removal.
SELF=/data/adb/service.d/classic_quest_hands_restore.sh
LOG=/data/adb/classic_quest_hands_restore.log
exec >"$LOG" 2>&1
# Do not overwrite the preferences if the module has been reinstalled.
if [ -d /data/adb/modules/classic_quest_hands ] && [ ! -e /data/adb/modules/classic_quest_hands/remove ]; then
  echo 'Module exists again; skipping restoration.'; rm -f "$SELF"; exit 0
fi
[ "$(getprop ro.build.version.incremental)" = 49845030443200410 ] || { echo 'Unsupported firmware; skipping'; rm -f "$SELF"; exit 1; }
n=0
while [ "$(getprop sys.boot_completed)" != 1 ]; do
  n=$((n+1)); [ "$n" -lt 120 ] || { echo 'Boot completion timed out; will retry on next boot'; exit 1; }
  sleep 2
done
PREF=$(command -v oculuspreferences) || { echo 'oculuspreferences not found'; exit 1; }
BB=/data/adb/magisk/busybox
run_pref() {
  if [ -x "$BB" ]; then "$BB" timeout 15 "$PREF" --setc "$1" -1
  else timeout 15 "$PREF" --setc "$1" -1; fi
}
n=0
while [ "$n" -lt 3 ]; do
  status=0
  run_pref shellenv_home_1p_embodiment || status=1
  run_pref shellenv_local_body_visible || status=1
  run_pref shellenv_ghost_hands_visible || status=1
  if [ "$status" = 0 ]; then
    echo 'Default avatar rendering preferences restored. Reboot again if needed.'
    rm -f "$SELF"; exit 0
  fi
  n=$((n+1)); sleep 5
done
echo 'Restore failed; will retry on next boot. See README for manual restoration.'
exit 1
