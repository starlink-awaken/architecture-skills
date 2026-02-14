#!/bin/bash
#===============================================================================
# init.sh - 初始化安装脚本
#
# 用法:
#   ./init.sh [OPTIONS]
#
# 选项:
#   -g, --global   全局安装 (需要sudo)
#   -p, --prefix PREFIX  安装前缀
#   -h, --help      显示帮助
#===============================================================================

set -e

# 颜色
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
NC='\033[0m'

PREFIX="$HOME/.local"
GLOBAL=false

show_help() {
    head -15 "$0" | tail -10
    exit 0
}

while [[ $# -gt 0 ]]; do
    case $1 in
        -g|--global) GLOBAL=true; PREFIX="/usr/local"; shift ;;
        -p|--prefix) PREFIX="$2"; shift 2 ;;
        -h|--help) show_help ;;
        *) shift ;;
    esac
done

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BIN_DIR="$PREFIX/bin"
MAN_DIR="$PREFIX/share/man/man1"

echo -e "${BLUE}🎯 Architecture Skills 安装器${NC}"
echo ""

# 创建目录
echo -e "${YELLOW}📁 创建目录...${NC}"
mkdir -p "$BIN_DIR"
mkdir -p "$MAN_DIR"

# 复制脚本
echo -e "${YELLOW}📦 安装CLI工具...${NC}"
for script in "$SCRIPT_DIR"/bin/*; do
    name=$(basename "$script")
    cp "$script" "$BIN_DIR/$name"
    chmod +x "$BIN_DIR/$name"
    echo "  ✓ $name"
done

# 添加到PATH (如果需要)
SHELL_RC="$HOME/.zshrc"
if [[ -f "$HOME/.bashrc" ]]; then
    SHELL_RC="$HOME/.bashrc"
fi

# 检查是否已添加
if ! grep -q "architecture-skills" "$SHELL_RC" 2>/dev/null; then
    echo ""
    echo -e "${YELLOW}➕ 添加到 PATH...${NC}"
    echo "" >> "$SHELL_RC"
    echo "# Architecture Skills" >> "$SHELL_RC"
    echo "export PATH=\"\$PATH:$BIN_DIR\"" >> "$SHELL_RC"
    echo "  ✓ 已添加到 $SHELL_RC"
    echo "  ✓ 请运行: source $SHELL_RC"
fi

echo ""
echo -e "${GREEN}✅ 安装完成!${NC}"
echo ""
echo "📋 下一步:"
echo "   1. source $SHELL_RC"
echo "   2. arch-new \"我的系统\""
echo "   3. c4-generate system"
echo "   4. adr-new \"决策标题\""
