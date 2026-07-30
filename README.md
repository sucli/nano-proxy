# nano-proxy

> 一条命令，把裸 VPS 变成代理服务器。

## 这是什么

你买了一台 VPS，想搭代理自己用。网上教程要么太老、要么太复杂、要装面板、要配 Nginx、要申请证书...

**nano-proxy** 把这一切简化成一条命令：

```bash
curl -sSL https://raw.githubusercontent.com/sucli/nano-proxy/main/install.sh | sudo bash
sudo nano-proxy init
```

30 秒后，你得到一个可以直接导入 v2rayTun / V2RayN / Shadowrocket 的代理服务器。

## 快速开始

### 1. 安装

在 VPS 上执行：

```bash
curl -sSL https://raw.githubusercontent.com/sucli/nano-proxy/main/install.sh | sudo bash
```

### 2. 初始化

```bash
sudo nano-proxy init
```

脚本会自动完成：
- 检测系统（Ubuntu / Debian / CentOS）
- 下载安装 Xray-core（官方最新版）
- 生成 UUID 和配置文件
- 配置防火墙规则
- 注册 systemd 服务（开机自启）
- 启动 Xray
- 输出客户端导入链接

### 3. 连接

复制终端打印的 `vmess://` 链接，导入到你的客户端：

- **v2rayTun**（iOS/Android）：点击 + → 扫码/粘贴导入
- **V2RayN**（Windows）：服务器 → 从剪贴板导入
- **Shadowrocket**（iOS）：右上角 + → 类型选 Vmess → 粘贴链接
- **V2RayX**（macOS）：Configure → Import

## 命令一览

| 命令 | 说明 |
|------|------|
| `sudo nano-proxy init` | 一键初始化代理服务器 |
| `nano-proxy status` | 查看运行状态 |
| `nano-proxy link` | 重新打印连接信息 |
| `sudo nano-proxy config port 8443` | 修改端口 |
| `sudo nano-proxy config path /secret` | 修改 WS 路径 |
| `sudo nano-proxy uninstall` | 卸载清理 |

## 默认配置

| 项目 | 值 |
|------|------|
| 协议 | vmess |
| 传输 | ws |
| 端口 | 443 |
| WS 路径 | /ws |
| alterId | 0 |

所有值都可以事后用 `nano-proxy config` 修改。

## 支持的 VPS

- ✅ Ubuntu 18.04 / 20.04 / 22.04 / 24.04
- ✅ Debian 10 / 11 / 12
- ✅ CentOS 7 / 8 / Stream
- ✅ 腾讯云 / 阿里云 / AWS / Vultr / DigitalOcean

需要在云服务商的安全组中放行对应端口（默认 443）。

## 卸载

```bash
sudo nano-proxy uninstall
```

会清理：xray 二进制、配置文件、systemd 服务、防火墙规则。

## 常见问题

**Q: 连不上怎么办？**

1. 检查云服务商安全组/防火墙是否放行了端口
2. 运行 `nano-proxy status` 确认服务正常
3. 运行 `journalctl -u xray -n 20` 查看日志

**Q: 可以用 CDN 吗？**

可以。把地址改成 CDN 域名，客户端开启 TLS（填 CDN 的域名作为 host）。

**Q: 和 x-ui 有什么区别？**

x-ui 有 Web 面板，功能多，但也更重。nano-proxy 追求极致简单——没有面板、没有数据库、不装 Nginx、不申请证书。适合个人自用。

## 协议

MIT
