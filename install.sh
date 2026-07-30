#!/bin/bash
# nano-proxy 安装脚本
# 用法: curl -sSL https://raw.githubusercontent.com/sucli/nano-proxy/main/install.sh | bash

set -e

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
NC='\033[0m'

INSTALL_DIR="/usr/local/nano-proxy"
BIN_DIR="/usr/local/bin"

echo -e "${CYAN}╔══════════════════════════════════════╗${NC}"
echo -e "${CYAN}║       nano-proxy 安装脚本           ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════╝${NC}"
echo ""

# 检查 root
if [[ $EUID -ne 0 ]]; then
    echo -e "${RED}请用 root 运行: sudo bash install.sh${NC}"
    exit 1
fi

# 下载主脚本
echo -e "${GREEN}[1/3]${NC} 下载 nano-proxy..."
mkdir -p "$INSTALL_DIR"
curl -sSL -o "$INSTALL_DIR/nano-proxy" \
    "https://raw.githubusercontent.com/sucli/nano-proxy/main/nano-proxy"
chmod +x "$INSTALL_DIR/nano-proxy"

# 下载配置模板
echo -e "${GREEN}[2/4]${NC} 下载配置模板..."
mkdir -p "$INSTALL_DIR/templates"
curl -sSL -o "$INSTALL_DIR/templates/config.json" \
    "https://raw.githubusercontent.com/sucli/nano-proxy/main/templates/config.json"
curl -sSL -o "$INSTALL_DIR/templates/config-tls.json" \
    "https://raw.githubusercontent.com/sucli/nano-proxy/main/templates/config-tls.json"
curl -sSL -o "$INSTALL_DIR/templates/config-reality.json" \
    "https://raw.githubusercontent.com/sucli/nano-proxy/main/templates/config-reality.json"

# 创建软链接
echo -e "${GREEN}[4/4]${NC} 创建命令链接..."
ln -sf "$INSTALL_DIR/nano-proxy" "$BIN_DIR/nano-proxy"

echo ""
echo -e "${GREEN}✅ nano-proxy 安装完成！${NC}"
echo ""
echo -e "  现在运行: ${CYAN}nano-proxy init${NC}"
echo -e "  查看帮助: ${CYAN}nano-proxy help${NC}"
echo ""
