# Topic: cli-rename

## 簡述

將對外 CLI 指令名稱從 `dtach-ss` 改為 `dtachss`（無連字號，較短易輸入）。專案／repo 名稱維持 `dtach-ss` 不變，只改指令名。安裝時透過獨立的遷移程式卸載所有舊名指令，再裝上新名。

## 涉及的專案與目錄

- `src/` — 主程式與遷移程式
- `install.sh` / `uninstall.sh` — 安裝與解除安裝
- `README.md` — 使用說明

## 文件對照

| Topic 檔案 | 對應 Spec |
|------------|-----------|
| 本 topic 的命名與遷移決策 | `spec/01-cli-naming.md` |
