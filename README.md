# Classic Quest Hands v1.0.0

Unofficial Magisk module for the original Oculus Quest on v50 (build `49845030443200410`). The manual preference changes were reported working on that build; the packaged module has not yet been tested on physical hardware. Magisk 30.7 is the target version. Other firmware is deliberately rejected.

## Install

1. Copy this ZIP to the headset (do not extract it).
2. Open Magisk > Modules > Install from storage, select the ZIP, then reboot.
3. Disable Direct Touch if desired and check the home environment. If the first boot needed to retry the writes, reboot again to reload the renderer.

Alternatively from a computer with ADB and granted root:

```cmd
adb push ClassicQuestHands-v1.0.0.zip /sdcard/Download/
adb shell su -c "magisk --install-module /sdcard/Download/ClassicQuestHands-v1.0.0.zip"
adb reboot
```

## What changes

| Preference | Enabled module | Stock default on removal |
| --- | --- | --- |
| shellenv_home_1p_embodiment | 0 | -1 |
| shellenv_local_body_visible | 0 | -1 |
| shellenv_ghost_hands_visible | 1 | -1 |

The module uses `oculuspreferences --setc`, applies during installation and retries after boot. No system APKs, boot images, SELinux policy, or tracking settings are modified. Existing custom values of these three preferences are not backed up; removal restores the stock no-override values rather than the previous custom values.

## Remove / restore

Remove the module from Magisk and reboot. The removal hook schedules restoration after Android boots; a second reboot may be needed for the renderer to pick up the defaults. Simply disabling the module stops future reapplication but does not revert saved preferences. For manual restoration, disable/remove the module first, then:

```cmd
adb shell su -c "oculuspreferences --setc shellenv_home_1p_embodiment -1"
adb shell su -c "oculuspreferences --setc shellenv_local_body_visible -1"
adb shell su -c "oculuspreferences --setc shellenv_ghost_hands_visible -1"
adb reboot
```

If Magisk removal is pending, let it finish before manual restoration. If the automatic restoration keeps failing, its pending one-shot script can be canceled with `adb shell su -c "rm -f /data/adb/service.d/classic_quest_hands_restore.sh"` before manually restoring the preferences.

## Troubleshooting

- The module's Action button reapplies the preferences; reboot afterward if necessary.
- `adb shell su -c "cat /data/adb/modules/classic_quest_hands/last-boot.log"`
- `adb shell su -c "cat /data/adb/classic_quest_hands_restore.log"`
- Verify preferences with `adb shell su -c "oculuspreferences --getc shellenv_home_1p_embodiment shellenv_local_body_visible shellenv_ghost_hands_visible"`.

No proprietary Meta files are included. Not affiliated with Meta or Magisk. Magisk module format: https://topjohnwu.github.io/Magisk/guides.html
