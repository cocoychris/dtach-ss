#!/bin/bash
# dtach-ss 遷移腳本
#
# 從舊版 ds、dtach-session 遷移至 dtach-ss

set -euo pipefail

INSTALL_DIR="${1:-$HOME/.local/bin}"

BLUE='\033[0;34m'
YELLOW='\033[1;33m'
NC='\033[0m'

info()    { echo -e "${BLUE}[INFO]${NC} $1"; }
warning() { echo -e "${YELLOW}[WARN]${NC} $1"; }

found=false

# 清理舊版 ~/bin/ds
if [ -f "$HOME/bin/ds" ]; then
    rm -f "$HOME/bin/ds"
    warning "已移除舊版指令：~/bin/ds"
    found=true
fi

# 清理舊版 dtach-session
if [ -f "$INSTALL_DIR/dtach-session" ]; then
    rm -f "$INSTALL_DIR/dtach-session"
    warning "已移除舊版指令：dtach-session"
    found=true
fi

if [ "$found" = false ]; then
    info "無需遷移"
fi
