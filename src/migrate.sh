#!/bin/bash
################################################################################
# migrate.sh - 舊名指令遷移模組
################################################################################
#
# 本檔案設計為「被動態 import（source）」而非獨立執行：
#   source "<path>/migrate.sh"
#   migrate_legacy_commands "$INSTALL_DIR"
#
# 集中清除歷史命名的指令，使安裝主流程不需關心 legacy 名稱。
# 指令名演進：ds → dtach-session → dtach-ss → dtachss
# 每次新增一代命名，只需在 LEGACY_COMMANDS 補上一筆。
#
################################################################################

# 被 source 時若呼叫端未提供 log 函式，補上最小 fallback（單獨測試也可用）
if ! declare -F info >/dev/null 2>&1; then
    info()    { echo "[INFO] $1"; }
fi
if ! declare -F warning >/dev/null 2>&1; then
    warning() { echo "[WARN] $1"; }
fi

# 歷史指令名清單，格式："<相對 HOME 或絕對的路徑樣板>"
#   {INSTALL_DIR} 會被替換為實際安裝目錄
#   {HOME}        會被替換為 $HOME
LEGACY_COMMANDS=(
    "{HOME}/bin/ds"
    "{INSTALL_DIR}/dtach-session"
    "{INSTALL_DIR}/dtach-ss"
)

# 清除所有 legacy 指令；參數：安裝目錄（預設 ~/.local/bin）
migrate_legacy_commands() {
    local install_dir="${1:-$HOME/.local/bin}"
    local found=false

    local entry path
    for entry in "${LEGACY_COMMANDS[@]}"; do
        path="${entry/\{INSTALL_DIR\}/$install_dir}"
        path="${path/\{HOME\}/$HOME}"
        if [ -e "$path" ]; then
            rm -f "$path"
            warning "已移除舊版指令：$path"
            found=true
        fi
    done

    if [ "$found" = false ]; then
        info "無需遷移舊版指令"
    fi
}

# 允許直接執行（例如手動清理）：bash migrate.sh [install_dir]
if [ "${BASH_SOURCE[0]}" = "${0}" ]; then
    migrate_legacy_commands "${1:-$HOME/.local/bin}"
fi
