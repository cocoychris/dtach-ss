# dtach-ss — 規格總覽

## 專案目的

`dtach-ss` 是 [dtach](https://github.com/crigler/dtach) session 的輕量管理層。dtach 本身只提供 attach/create，缺少管理層；dtach-ss 補上列出 session 狀態、終止 session、清理死掉 socket 的功能，讓 persistent shell session 在 SSH 斷線後仍可被方便地管理。

## 專案範疇

- CLI 工具：列出（含狀態）、附加／建立、終止、清理 session
- 安裝／解除安裝腳本：本機或遠端伺服器部署
- 舊指令遷移：每次安裝時清除歷史命名的指令，集中在獨立的遷移程式

不在範疇內：session 內容的同步、多機 session 共享、終端機多工（交給 tmux/screen）。

## 規格索引

| # | 檔案 | 說明 |
|---|------|------|
| 01 | [cli-naming.md](01-cli-naming.md) | 對外指令命名與舊名遷移策略 |
