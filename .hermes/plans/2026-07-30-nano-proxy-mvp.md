# nano-proxy MVP Implementation Plan

> **Goal:** 一条命令把裸 VPS 变成代理服务器

**Architecture:** Bash 单文件脚本，零依赖，curl 一行安装。核心 4 个命令：init / status / link / uninstall。

**Tech Stack:** Bash, xray-core, systemd

---

### Task 1: 创建项目骨架和 install.sh
### Task 2: 创建 xray config.json 模板
### Task 3: nano-proxy 主框架（参数解析 + help）
### Task 4: init — 系统检测 + 安装 xray
### Task 5: init — 生成配置 + xray 设置
### Task 6: init — systemd 服务 + 启动验证
### Task 7: init — 输出连接信息 + vmess 链接
### Task 8: status 命令
### Task 9: link 命令
### Task 10: uninstall 命令
### Task 11: README.md
### Task 12: git init + 首次提交
