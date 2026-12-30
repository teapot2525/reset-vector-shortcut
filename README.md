# Reset Vector Shortcut

[![GitHub Release](https://img.shields.io/github/v/release/teapot2525/reset-vector-shortcut)](https://github.com/teapot2525/reset-vector-shortcut/releases/latest)　[![License: MIT](https://img.shields.io/github/license/teapot2525/reset-vector-shortcut)](LICENSE)

[English](#english) | [日本語](#日本語)

---

## English

Root action module to reset the pinned home screen shortcut state (`com.android.shell.xml`) for LSPosed Vector Manager.

### Why?
When switching to a launcher that does not carry over shortcuts, Android's `ShortcutService` may keep stale pinned shortcut records under `com.android.shell.xml`. This causes LSPosed Vector Manager to show a checkmark and ignore taps when trying to recreate the home screen shortcut.

### Requirements
- Magisk v28 or later (for the module **Action** button; KernelSU and APatch also support `action.sh`, though untested)
- LSPosed Vector Manager

### Usage
1. Download the latest release ZIP from [Releases](https://github.com/teapot2525/reset-vector-shortcut/releases/latest), flash it in your root manager (**Modules** -> **Install from storage**), and reboot.
2. Whenever you need to recreate the Vector shortcut, go to **Modules** -> **Reset Vector Shortcut** -> tap **Action**.
3. Reboot your device.
4. Open Vector Manager -> **System status** -> **How to open Vector** -> **Home screen shortcut**.

### Note
Deleting `/data/system_ce/0/shortcut_service/packages/com.android.shell.xml` removes all pinned shortcut records associated with `com.android.shell`. Any existing `com.android.shell` shortcuts already placed on your home screen (including Vector's) will stop working after reboot and will need to be recreated.

---

## 日本語

LSPosed Vector Manager のピン留めホーム画面ショー トカットの登録状態（`com.android.shell.xml`）をリ セットするアクションモジュールです。

### 概要
ショートカットを引き継げないホームアプリ（ランチャー）へ変更した際、Android の `ShortcutService` が `com.android.shell.xml` 内に古いピン留め記録を残すことがあります。その結果、Vector 側で作成済み扱い （チェックマーク付き）のままになり、タップしても再作成できなくなります。このモジュールでは「アクション」ボタンから該当ファイルを削除し、再作成できる状態に戻せます。

### 動作要件
- Magisk v28 以降（モジュールの**アクション**ボタ ンを使用するため。KernelSU / APatch でも `action.sh` に対応しているため動作する可能性がありますが未 検証です）
- LSPosed Vector Manager

### 使い方
1. [Releases](https://github.com/teapot2525/reset-vector-shortcut/releases/latest) から最新バージョ ンの ZIP ファイルをダウンロードし、root 管理アプリの **モジュール** → **ストレージからインストール** から導入して再起動します。
2. ショートカットを作り直したいときに、**モジュー ル** → **Reset Vector Shortcut** → **アクション** をタップします。
3. 端末を再起動します。
4. Vector Manager を開き、**System status** → **How to open Vector** → **Home screen shortcut** から再配置します。

### 注意点
`/data/system_ce/0/shortcut_service/packages/com.android.shell.xml` を削除すると、`com.android.shell` に紐づくピン留めショートカットの登録情報がすべて消去されます。すでにホーム画面へ設置済みのショートカット（Vector を含む）も再起動後は使えなくなるた め、必要に応じて削除したうえで再作成してください。
