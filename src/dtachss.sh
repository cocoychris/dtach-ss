#!/bin/bash
################################################################################
# dtachss - dtach session 管理工具
################################################################################
#
# 使用方式：
#   dtachss                  # 列出所有 session
#   dtachss <name>           # 附加或建立 session
#   dtachss ls               # 列出所有 session
#   dtachss kill <name>      # 終止 session
#   dtachss clean            # 清理已終止的 session
#   dtachss help             # 顯示幫助
#
################################################################################

VERSION="0.3.0"

# 指令自我命名：訊息一律以實際呼叫名呈現，未來改名也不需動內文
CMD="$(basename "$0")"

SESSION_DIR="$HOME/.dtach-sessions"
mkdir -p "$SESSION_DIR"

GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
RED='\033[0;31m'
NC='\033[0m'

show_help() {
    cat << EOF
$CMD $VERSION - dtach session 管理工具

輕量級的 dtach session 管理器，用於建立、附加、列出及終止
persistent shell session。SSH 斷線後 session 繼續運行。

用法：
  $CMD                  列出所有 session
  $CMD <name>           附加到 session（不存在則建立）

指令：
  ls                        列出所有 session
  kill <name>               終止指定 session
  clean                     清理已終止的 session

選項：
  -h, --help                顯示此說明
  -v, --version             顯示版本

範例：
  $CMD ai-training      # 建立或附加到 ai-training session
  $CMD kill ai-training # 終止 ai-training session

快捷鍵：
  Ctrl+\\                    分離 session（進程繼續運行）

Session 檔案位於：$SESSION_DIR
EOF
}

list_sessions() {
    echo -e "${BLUE}=== dtach Sessions ===${NC}"
    echo ""

    if [ -z "$(ls -A "$SESSION_DIR" 2>/dev/null)" ]; then
        echo "無活動 session"
        return
    fi

    for socket in "$SESSION_DIR"/*; do
        if [ -S "$socket" ]; then
            session_name=$(basename "$socket")
            if fuser "$socket" >/dev/null 2>&1; then
                echo -e "${GREEN}●${NC} $session_name (活動)"
            else
                echo -e "${RED}●${NC} $session_name (已終止，可用 '$CMD clean' 清理)"
            fi
        fi
    done

    echo ""
    echo "使用 '$CMD <name>' 附加到 session"
    echo "使用 '$CMD clean' 清理已終止的 session"
}

attach_or_create() {
    local session_name="$1"
    local session_path="$SESSION_DIR/$session_name"

    if [ -S "$session_path" ]; then
        echo -e "${GREEN}附加到現有 session: $session_name${NC}"
        echo "按 Ctrl+\\ 分離 session"
        echo ""
        dtach -a "$session_path"
    else
        echo -e "${BLUE}建立新 session: $session_name${NC}"
        echo "按 Ctrl+\\ 分離 session"
        echo ""
        dtach -A "$session_path" -z bash
    fi
}

kill_session() {
    local session_name="$1"
    local session_path="$SESSION_DIR/$session_name"

    if [ ! -S "$session_path" ]; then
        echo -e "${RED}Session 不存在: $session_name${NC}"
        return 1
    fi

    local pids
    pids=$(fuser "$session_path" 2>/dev/null)
    if [ -n "$pids" ]; then
        for pid in $pids; do
            local pgid
            pgid=$(ps -o pgid= -p "$pid" 2>/dev/null | tr -d ' ')
            if [ -n "$pgid" ] && [ "$pgid" != "0" ]; then
                kill -- -"$pgid" 2>/dev/null || kill "$pid" 2>/dev/null || true
            fi
        done
        sleep 0.3
    fi
    rm -f "$session_path"
    echo -e "${GREEN}Session 已終止: $session_name${NC}"
}

clean_sessions() {
    echo "清理已終止的 session..."

    local cleaned=0
    for socket in "$SESSION_DIR"/*; do
        if [ -S "$socket" ]; then
            session_name=$(basename "$socket")
            if ! fuser "$socket" >/dev/null 2>&1; then
                rm -f "$socket"
                echo -e "${YELLOW}已清理: $session_name${NC}"
                cleaned=$((cleaned + 1))
            fi
        fi
    done

    if [ $cleaned -eq 0 ]; then
        echo "無需清理"
    else
        echo -e "${GREEN}已清理 $cleaned 個已終止的 session${NC}"
    fi
}

case "${1:-}" in
    "")             list_sessions ;;
    ls|list)        list_sessions ;;
    kill)
        [ -z "${2:-}" ] && { echo "用法: $CMD kill <session_name>"; exit 1; }
        kill_session "$2"
        ;;
    clean)          clean_sessions ;;
    help|--help|-h) show_help ;;
    -v|--version)   echo "$CMD $VERSION" ;;
    *)              attach_or_create "$1" ;;
esac
