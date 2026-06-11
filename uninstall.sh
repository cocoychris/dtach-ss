#!/bin/bash
# dtach-ss 解除安裝腳本

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
INSTALL_DIR="${1:-$HOME/.local/bin}"
SESSION_DIR="$HOME/.dtach-sessions"

_LIB="/usr/local/lib/shell-scripts-lib"
if [[ ! -d "$_LIB" ]]; then
    echo "[ERR] 缺少 shell-scripts-lib，請先執行安裝："
    echo "      git clone git@github.com:cocoychris/shell-scripts-lib.git"
    echo "      sudo bash shell-scripts-lib/install.sh"
    exit 1
fi
source "$_LIB/log.sh"
source "$_LIB/pause-if-direct.sh"

# 動態載入舊名遷移模組（提供 migrate_legacy_commands），用於清掉殘留舊名指令
source "$SCRIPT_DIR/src/migrate.sh"

remove_if_exists() {
    local path="$1" label="$2"
    if [ -e "$path" ]; then
        rm -rf "$path"
        success "已移除 $label：$path"
    else
        info "$label 不存在，跳過：$path"
    fi
}

main() {
    echo "=========================================="
    echo "dtach-ss 解除安裝"
    echo "=========================================="
    echo ""

    remove_if_exists "$INSTALL_DIR/dtachss" "指令"

    # 清掉任何殘留的歷史命名指令
    migrate_legacy_commands "$INSTALL_DIR"

    if [ -d "$SESSION_DIR" ]; then
        warning "保留 session 目錄：$SESSION_DIR"
        info "如需完全移除，請手動執行：rm -rf $SESSION_DIR"
    fi

    echo ""
    echo "=========================================="
    echo "解除安裝完成！"
    echo "=========================================="
}

main "$@"
