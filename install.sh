#!/bin/bash
################################################################################
# install.sh - dtach-ss 安裝腳本
################################################################################
#
# 用途：
#   在遠端伺服器或本機安裝 dtach-ss 工具
#
# 使用方式：
#   chmod +x install.sh
#   ./install.sh
#
# 安裝內容：
#   ~/.local/bin/dtachss     主程式（每次安裝都會更新）
#
################################################################################

set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SYSTEM_SCRIPTS_DIR="$SCRIPT_DIR/src"
INSTALL_DIR="$HOME/.local/bin"

_LIB="/usr/local/lib/shell-scripts-lib"
if [[ ! -d "$_LIB" ]]; then
    echo "[ERR] 缺少 shell-scripts-lib，請先執行安裝："
    echo "      git clone git@github.com:cocoychris/shell-scripts-lib.git"
    echo "      sudo bash shell-scripts-lib/install.sh"
    exit 1
fi
source "$_LIB/log.sh"
source "$_LIB/pause-if-direct.sh"

# 動態載入舊名遷移模組（提供 migrate_legacy_commands）
source "$SCRIPT_DIR/src/migrate.sh"

command_exists() { command -v "$1" >/dev/null 2>&1; }

################################################################################
# 步驟 1: 安裝 dtach
################################################################################
install_dtach() {
    if command_exists dtach; then
        info "dtach 已安裝，跳過"
        return
    fi

    info "安裝 dtach..."
    sudo apt-get update -qq
    sudo apt-get install -y dtach > /dev/null 2>&1
    success "dtach 安裝完成"
}

################################################################################
# 步驟 2: 安裝系統腳本（每次都覆寫，保持最新版本）
################################################################################
install_system_scripts() {
    info "安裝系統腳本到 $INSTALL_DIR ..."
    mkdir -p "$INSTALL_DIR"

    cp "$SYSTEM_SCRIPTS_DIR/dtachss.sh" "$INSTALL_DIR/dtachss"
    chmod +x "$INSTALL_DIR/dtachss"

    success "dtachss 已安裝"
}

################################################################################
# 步驟 3: 設定 PATH
################################################################################
setup_path() {
    info "配置 PATH..."

    if [[ ":$PATH:" == *":$INSTALL_DIR:"* ]]; then
        info "$INSTALL_DIR 已在 PATH 中"
        return
    fi

    local added=false
    for rc in "$HOME/.bashrc" "$HOME/.zshrc"; do
        if [ -f "$rc" ] && ! grep -q "$INSTALL_DIR" "$rc"; then
            printf '\nexport PATH="%s:$PATH"\n' "$INSTALL_DIR" >> "$rc"
            added=true
        fi
    done

    export PATH="$INSTALL_DIR:$PATH"

    if [ "$added" = true ]; then
        success "已將 $INSTALL_DIR 加入 PATH（重新登入後生效）"
    fi
}

################################################################################
# 步驟 4: 驗證安裝
################################################################################
verify_installation() {
    echo ""
    echo "=========================================="
    echo "安裝驗證結果"
    echo "=========================================="

    command_exists dtach \
        && echo -e "${GREEN}✓${NC} dtach" \
        || echo -e "${RED}✗${NC} dtach 未安裝"

    [ -x "$INSTALL_DIR/dtachss" ] \
        && echo -e "${GREEN}✓${NC} dtachss" \
        || echo -e "${RED}✗${NC} dtachss 未找到"

    echo "=========================================="
}

################################################################################
# 主程式
################################################################################
main() {
    echo "=========================================="
    echo "dtach-ss 安裝"
    echo "=========================================="
    echo ""

    install_dtach;          echo ""
    migrate_legacy_commands "$INSTALL_DIR"
    install_system_scripts; echo ""
    setup_path;             echo ""
    verify_installation

    echo ""
    echo "=========================================="
    echo "安裝完成！"
    echo "=========================================="
    echo ""
    echo "快速開始："
    echo "  dtachss               # 列出所有 session"
    echo "  dtachss my-session    # 建立或附加到 session"
    echo ""
    echo "分離 session：Ctrl+\\"
    echo "=========================================="
}

main "$@"
