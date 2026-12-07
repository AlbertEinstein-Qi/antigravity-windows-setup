---
name: antigravity-windows-setup
description: 为 Windows 用户安装 Google Antigravity、核查 Google 账号及地区资格、完成 OAuth 登录、诊断模型连接问题，并在符合服务条件的网络中使用现有 HTTP 或 mixed 代理（无需 TUN）创建独立的桌面启动快捷方式。适用于 v2rayN、Clash 等客户端的本地 HTTP 代理排查。
---

# Antigravity Windows 安装与无 TUN 启动

版本：1.0 ｜ 官方资料核查日期：2026-12-07

## 目标与边界

帮助同学在 Windows 10/11 上从零完成安装、账号登录、模型对话测试和带官方图标的独立启动器。仅在用户具备 Google 服务资格、符合当地要求且获准使用其网络代理时配置连接。账号国籍与服务使用资格不是同一回事；不通过伪造居住地、修改客户端、共享凭证或其他方式规避地区限制。

这是一个引导式 Skill，不是无人值守安装器。账号登录、年龄验证、地区更正申请及 OAuth 授权由用户本人操作。仅在用户确认后安装软件、创建文件或更新快捷方式。不要索要密码、验证码、授权码、Cookie、Token 或 VPN 订阅链接，不要上传完整日志。不要关闭防火墙、修改注册表、永久系统代理、系统级环境变量或 PowerShell 执行策略。不要默认开启 TUN，也不要结束其他开发工具的进程。

## 0. 环境预检

- 确认 Windows 版本、系统架构（x64/ARM64）、当前 Google 账号类型、实际所在地区及账号关联地区是否符合官方条件。
- 如使用已获准的代理，确认本机客户端正在运行，查看 HTTP 或 mixed 端口，不能误用纯 SOCKS 端口。v2rayN 常见示例是 10808；Clash 的端口因配置而异，不要猜测。
- 用户可在任意 PowerShell 目录运行下文命令（包括 System32），不需要管理员权限，也无需退出 Conda base。
- 若本机普通网络即可完成登录和对话，不需要额外代理，直接跳到安装及正常快捷方式步骤。

## 1. Google 账号资格及地区核查

1. 使用个人 Google 账号（通常为 Gmail）；个人免费计划亦可使用，需年满 18 岁。学校 Workspace 账号可能另有管理员策略，参见官方 FAQ。
2. 登录自己的账号，打开 https://policies.google.com/terms 和 https://policies.google.com/country-association-form ，查看当前关联国家/地区。
3. 对照 https://antigravity.google/docs/faq/ 中的 geographical availability。2026-12-07 官方名单包含中国香港、新加坡、日本、美国，不包含中国大陆。实际使用地点也必须符合服务可用性条件；不要把国籍、网页 Gemini 可用性、账号地区或 VPN 节点标签当作资格保证。
4. 只有关联地区确实错误，才通过官方表单提交真实的更正理由；不应统一要求同学选择新加坡或美国。账号符合要求时无需修改。若实际位置不受支持，停止 Antigravity 开通流程，说明限制并建议使用当地可用的替代工具。若实际位于受支持地区但被误判，进入第 5 节的地区错误分支。
5. 不要求购买 Google AI Pro；付费不是地区或代理故障的修复措施。

## 2. 从官网下载和安装

打开 https://antigravity.google/download/ ，选择 Antigravity App 的 Windows 安装包及匹配架构。按界面完成安装，不使用第三方镜像或修改版。必要时请用户核对安装包来源与数字签名；签名异常时停止安装。

先检查默认安装路径：

```powershell
$exe = "$env:LOCALAPPDATA\Programs\antigravity\Antigravity.exe"
Test-Path -LiteralPath $exe -PathType Leaf
```

返回 True 才使用该路径。否则在开始菜单找到 Antigravity，右键打开文件位置，再右键快捷方式 → 属性 → 目标，记录实际 exe 路径。开始菜单的 Programs 目录通常只有快捷方式，不是安装目录。`Get-Command antigravity -ErrorAction SilentlyContinue` 无输出仅表示命令可能不在 PATH。

## 3. 先检测网络，再配置应用级代理（TUN 关闭）

如果普通登录失败，且用户确实需要已获准的本地 HTTP/mixed 代理，请保持该代理运行，TUN 关闭。不需要修改现有系统代理模式。以下端口改成实际端口：

```powershell
$port = 10808
$proxy = "http://127.0.0.1:$port"
Test-NetConnection 127.0.0.1 -Port $port
curl.exe -I -x $proxy --connect-timeout 10 --max-time 20 https://oauth2.googleapis.com/token
```

解释：`TcpTestSucceeded : True` 仅说明本地端口可连接；`200 Connection established` 是代理建立隧道；后续来自目标服务的 HTTP 响应（例如 HEAD 测试收到 404/405）说明目标网络可达，不代表 OAuth 授权或模型资格通过。若超时或拒绝，检查代理是否运行、端口是否正确、网络是否正常；不要先重装软件。

保存用户工作，通过界面退出 Antigravity，再用任务管理器核实旧进程已退出；不要盲目结束所有名为 language_server 的进程。随后在同一 PowerShell 窗口执行：

```powershell
$port = 10808
$proxy = "http://127.0.0.1:$port"
$exe = "$env:LOCALAPPDATA\Programs\antigravity\Antigravity.exe"
# 若安装位置不同，将 $exe 替换为已核实的实际路径。
$env:HTTP_PROXY = $proxy
$env:HTTPS_PROXY = $proxy
$env:ALL_PROXY = $proxy
$env:NO_PROXY = "localhost,127.0.0.1,::1"
& $exe "--proxy-server=$proxy"
```

这些变量仅在当前 PowerShell 及其子进程内生效；关闭终端后不会保留为永久配置。普通系统代理未必被所有后台进程采用；同时设置环境变量和 Chromium 代理参数是本次实测有效的兼容性尝试，但不是官方保证，也不保证所有后台组件都遵循它。已打开的旧进程可能不会继承新配置。

## 4. 登录并验证模型

1. 在上述启动的 Antigravity App 内选择 Continue with Google（界面文字可能变化）。
2. 在系统浏览器核对 Google 授权页面域名，用户本人选择符合资格的账号并确认授权。完成后回到 Antigravity。保持本地回调地址可直连，不应通过远程代理访问 localhost。
3. 检查模型列表能加载。使用新对话发送无敏感信息的测试，例如“你好，请用一句话介绍你自己”。收到实际模型回复才算通过；浏览器登录成功、软件打开、更新下载成功均不能代替该验证。
4. 如果模型回复成功且 TUN 关闭，再进入第 6 节创建快捷方式。

## 5. 错误分支：按证据排查

| 现象 | 处理 |
| --- | --- |
| Sign-in failed while exchanging authorization code；oauth2.googleapis.com/token；dial tcp ...:443 / connectex / timeout | OAuth 网络连接失败。检查第 3 节的代理测试和进程继承情况，不能据此判断账号资格。 |
| Error Loading Models；loadCodeAssist | 查看内层错误；可能是网络、资格或其他 API 故障。 |
| 403 LOCATION_NOT_ELIGIBLE / UNSUPPORTED_LOCATION；1008；not available in your location | Google 地区资格拒绝。核对实际位置及账号关联地区，若存在误判使用官方支持渠道；不通过更换虚假地区或绕过服务限制处理。 |
| Failed to list WSL distros / wsl.exe --list --verbose | 如果只在 Windows 本机开发、其余功能正常，可暂不处理；这不是 OAuth 报错。 |
| 429 / quota exceeded | 检查额度与重置时间；不要和地区问题混淆。 |
| 新参数后仍然直连超时 | 检查旧进程是否完全退出、正确 exe、真实端口；若仍失败，报告版本和已脱敏日志给官方支持，不承诺无 TUN 方案适用于全部版本。 |

读取本地日志（路径来自实测版本；版本变化时需定位实际路径）：

```powershell
$log = "$env:APPDATA\Antigravity\logs\language_server.log"
if (Test-Path -LiteralPath $log) {
    Select-String -LiteralPath $log -Pattern 'Detected location|UNSUPPORTED_LOCATION|LOCATION_NOT_ELIGIBLE|ineligible|connectex|dial tcp' | Select-Object -Last 10
} else { Write-Host 'Log not found; locate the current version logs first.' }
```

仅在本地查看并核对时间戳（避免把旧报错当成当前状态）。分享前删除账号邮箱、IP、主机名、请求 ID、授权信息、本机用户名及其他敏感内容。若实际在支持地区但日志为 CN 等不匹配结果，可通过 https://discuss.ai.google.dev/ 和 https://support.google.com/websearch/workflow/9308722 反馈；后一渠道只用于 IP 地理信息纠错，并不保证修复 Antigravity。

## 6. 创建带官方图标的桌面快捷方式

先确保第 4 节通过。读 `scripts/create-launcher.ps1`，说明它仅写入当前用户 LocalAppData 下的独立启动器文件及桌面快捷方式，不修改原程序或系统代理。确认端口和 exe 路径后经用户同意执行脚本。

在 Skill 目录的 PowerShell 中运行（示例）：

```powershell
.\scripts\create-launcher.ps1 -Port 10808
```

非默认安装位置：

```powershell
.\scripts\create-launcher.ps1 -Port 10808 -ExePath 'D:\Apps\antigravity\Antigravity.exe'
```

如果脚本执行被策略阻止，不要更改执行策略或使用 Bypass；让用户审阅脚本后在 PowerShell 中粘贴其内容（默认参数适用时），或按组织政策处理。脚本不会默认覆盖已有同名文件。需更新本 Skill 已创建的启动器时，确认后加 `-Replace`。

生成的文件：
- `%LOCALAPPDATA%\Antigravity-ProxyLauncher\launch.cmd`：设置四个代理变量并启动 App；不需要留在桌面。
- 桌面 `Antigravity (Proxy).lnk`：通过 cmd 启动上述脚本，图标来自官方已安装 exe，避免与原快捷方式重名；命令行窗口最小化，可能短暂闪现。

如果桌面无变化：Win+D → F5，确认新 `.lnk` 存在，而不是期待原 `.bat` 变图标；右键快捷方式 → 属性 → 更改图标 → 浏览至实际 Antigravity.exe。如果快捷方式仍旧显示旧图标，先检查目标与 IconLocation，不默认清理系统图标缓存。详细操作见 `references/manual-launcher.md`。

## 7. 验收与撤销

- 保持本地代理运行、TUN 关闭；完全退出 App，再双击新快捷方式。
- 确认账号仍登录、模型列表可用、新对话能实际回复。
- 原有 Codex、Unity、Figma 等程序不需要改代理设置；从 Antigravity 派生的子进程仍可能继承其代理变量，因此本地 MCP 有问题时检查 NO_PROXY。
- 撤销：完全退出 App，删除新建的 `Antigravity (Proxy).lnk` 及 `%LOCALAPPDATA%\Antigravity-ProxyLauncher`（仅删除本 Skill 创建的文件，不删除 Antigravity 安装或用户数据）。原始启动方式保持不变。

交付时给出简短结果：实际地区资格是否通过、端口、安装路径是否确认、OAuth 网络测试、真实模型对话、快捷方式路径和仍存在的错误。不声称未验证的步骤成功。

官方资料与实测范围见 `references/sources.md`。
