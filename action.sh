#!/system/bin/sh
TARGET="/data/system_ce/0/shortcut_service/packages/com.android.shell.xml"
if [ -f "$TARGET" ]; then
  rm -f "$TARGET"
  echo "Deleted: $TARGET"
  echo "Reboot the device to clear the checkmark in Vector."
else
  echo "Already cleared (file not found)."
fi
