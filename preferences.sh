#!/system/bin/sh
# Apply only the three known rendering overrides.
[ "$(getprop ro.build.version.incremental)" = 49845030443200410 ] || { echo 'Unsupported firmware'; exit 1; }
PREF=$(command -v oculuspreferences) || { echo 'oculuspreferences not found'; exit 1; }
BB=/data/adb/magisk/busybox
run_pref() {
  if [ -x "$BB" ]; then
    "$BB" timeout 15 "$PREF" --setc "$1" "$2"
  else
    timeout 15 "$PREF" --setc "$1" "$2"
  fi
}
case "$1" in
  apply) body=0; hands=1 ;;
  restore) body=-1; hands=-1 ;;
  *) echo 'Expected apply or restore'; exit 2 ;;
esac
status=0
run_pref shellenv_home_1p_embodiment "$body" || status=1
run_pref shellenv_local_body_visible "$body" || status=1
run_pref shellenv_ghost_hands_visible "$hands" || status=1
exit "$status"
