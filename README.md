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
# 默认 vmess+ws（最简单）
sudo nano-proxy init

# 带 TLS（适合套 CDN）
sudo nano-proxy init --tls

# Reality 协议（抗封锁更强）
sudo nano-proxy init --protocol reality
```

### 3. 连接

复制终端打印的导入链接，粘贴到客户端即可。

支持的客户端：v2rayTun / V2RayN / Shadowrocket / V2RayX / Clash Meta

## 命令一览

| 命令 | 说明 |
|------|------|
| `sudo nano-proxy init [--tls] [--protocol]` | 一键初始化 |
| `nano-proxy status` | 查看运行状态 |
| `nano-proxy link` | 查看连接信息 |
| `nano-proxy stats` | 流量统计 |
| `sudo nano-proxy tls on/off` | 开关 TLS |
| `sudo nano-proxy protocol vmess/reality` | 切换协议 |
| `sudo nano-proxy client add <名称>` | 添加客户端 |
| `sudo nano-proxy client list` | 列出所有客户端 |
| `sudo nano-proxy client remove <名称>` | 删除客户端 |
| `sudo nano-proxy uninstall` | 卸载清理 |

## 协议对比

| | vmess+ws | vmess+ws+tls | vless+reality |
|------|------|------|------|
| 部署难度 | 极简 | 简单 | 简单 |
| 需要域名 | 否 | 建议 | 否 |
| 抗封锁 | 一般 | 好（套CDN） | 很好 |
| 速度 | 快 | 中等 | 快 |
| 适用场景 | 个人日常 | 长期稳定 | 高墙环境 |

## 客户端管理

为每个设备分配独立 UUID，方便管理和定位问题：

```bash
sudo nano-proxy client add phone     # 给手机加一个
sudo nano-proxy client add laptop    # 给笔记本加一个
sudo nano-proxy client list          # 查看所有客户端
sudo nano-proxy client remove phone  # 不用了就删
```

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

**Q: 怎么套 CDN？**

1. 用 `--tls` 初始化
2. 在 Cloudflare 把域名 A 记录指向 VPS IP，开启代理（橙色云朵）
3. 客户端地址填域名，TLS 开启，host 填域名
4. 端口改成 CDN 支持的（Cloudflare 支持 443/8443/2053/2083/2087/2096）

**Q: Reality 和 vmess 有什么区别？**

Reality 是新一代协议，伪装成访问正规网站（如微软），更难被识别。但部分老客户端不支持。v2rayTun、V2RayN 6.x+、Shadowrocket 都支持。

**Q: 和 x-ui 有什么区别？**

x-ui 有 Web 面板，功能多，但也更重。nano-proxy 追求极致简单——没有面板、没有数据库、不装 Nginx。适合个人自用。

## 协议

MIT
