# Reset Vector Shortcut

Magisk action module to reset the pinned home screen shortcut state (`com.android.shell.xml`) for LSPosed Vector Manager.

## Why?
When switching to a launcher that does not carry over shortcuts, Android's `ShortcutService` may keep stale pinned shortcut records under `com.android.shell.xml`. This causes LSPosed Vector Manager to show a checkmark and ignore taps when trying to recreate the home screen shortcut.

## Requirements
- Magisk v28 or later (for the module **Action** button)
- LSPosed Vector Manager

## Usage
1. Flash `reset_vector_sc-v1.0.zip` in Magisk (**Modules** -> **Install from storage**) and reboot.
2. Whenever you need to recreate the Vector shortcut, go to **Modules** -> **Reset Vector Shortcut** -> tap **Action**.
3. Reboot your device.
4. Open Vector Manager -> **System status** -> **How to open Vector** -> **Home screen shortcut**.

## Note
Deleting `/data/system_ce/0/shortcut_service/packages/com.android.shell.xml` removes all pinned shortcuts associated with `com.android.shell`.
