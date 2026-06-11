# dtach-ss

## 當前 topic

- **cli-rename**（`topic/cli-rename/`）— 指令改名為 `dtachss` 並處理舊名遷移。實作已完成並驗證。

## 技術決策與注意事項

- **指令名 vs 專案名**：專案／repo 名為 `dtach-ss`，安裝後的對外指令名為 `dtachss`（無連字號）。詳見 `spec/01-cli-naming.md`。
- **指令自我命名**：`src/dtachss.sh` 內所有指涉自身的訊息用 `CMD="$(basename "$0")"` 動態呈現，未來改名不需動內文。注意：直接從 `src/` 跑會顯示 `dtachss.sh`，安裝後（檔名 `dtachss`）才顯示 `dtachss`。
- **舊名遷移**：`src/migrate.sh` 是「可被 source 的模組」，提供 `migrate_legacy_commands <install_dir>`，由 `install.sh`／`uninstall.sh` 動態 import 後呼叫，集中清除歷史命名（`ds`、`dtach-session`、`dtach-ss`）。要再加新 legacy 名只需改 `LEGACY_COMMANDS` 陣列。
- **shell-scripts-lib 依賴**：`install.sh`／`uninstall.sh` 需要 `/usr/local/lib/shell-scripts-lib`（log + pause-if-direct）。migrate.sh 被 source 時若無 log 函式會用最小 fallback。
