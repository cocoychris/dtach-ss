#!/bin/bash
# dtach-ss 解除安裝腳本

set -euo pipefail

INSTALL_DIR="${1:-$HOME/.local/bin}"
SESSION_DIR="$HOME/.dtach-sessions"

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

info()    { echo -e "${BLUE}[INFO]${NC} $1"; }
success() { echo -e "${GREEN}[OK]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARN]${NC} $1"; }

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

    remove_if_exists "$INSTALL_DIR/dtach-ss" "指令"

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
