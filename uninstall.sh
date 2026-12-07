#!/system/bin/sh
MODDIR=${0%/*}
DEST=/data/adb/service.d/classic_quest_hands_restore.sh
mkdir -p /data/adb/service.d || exit 1
cp "$MODDIR/restore-once.sh" "$DEST.tmp" || exit 1
chmod 0755 "$DEST.tmp" || exit 1
mv -f "$DEST.tmp" "$DEST"
