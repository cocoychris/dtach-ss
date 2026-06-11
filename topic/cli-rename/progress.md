# Progress: cli-rename

## 快速恢復區

- **下次起點**：實作已完成並驗證，待使用者確認後可收尾
- **需要先讀的檔案**：`spec/01-cli-naming.md`
- **相關 Spec**：`spec/01-cli-naming.md`

## Spec 制定進度

### 待討論的設計議題

（無）

### 已定案

- [x] 對外指令名為 `dtachss`，不再安裝 `dtach-ss`
- [x] 遷移邏輯獨立成檔，由安裝程式動態 import（source）後呼叫
- [x] 遷移程式負責清除所有 legacy 指令名（`ds`、`dtach-session`、`dtach-ss`）

## 實作進度

### 狀態追蹤表

| Spec | 實作狀態 | 測試狀態 |
|------|----------|----------|
| 01-cli-naming | ✅ | — (手動驗證) |

### 待執行

（無）

### 已完成

- 主程式改名 `src/dtach-ss.sh` → `src/dtachss.sh`，內部訊息改用 `basename` 自我命名
- 遷移程式 `src/migrate.sh` 改為可被 source 的函式，新增清除 `dtach-ss`
- `install.sh` 動態 source 遷移程式並呼叫；安裝目標改為 `dtachss`
- `uninstall.sh` 移除 `dtachss`（並清掉殘留舊名）
- `README.md` 指令說明改用 `dtachss`
