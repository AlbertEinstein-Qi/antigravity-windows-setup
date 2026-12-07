[README.md](https://github.com/user-attachments/files/35973269/README.md)
# Antigravity Windows 安装助手

适用：Windows 10/11，具备 Google 服务资格的用户，需要借助已有、获准使用的本地 HTTP/mixed 代理处理连接故障，不开启 TUN。

## 使用方法

解压 ZIP，得到 `antigravity-windows-setup` 文件夹。不要只复制 SKILL.md（还需要脚本及参考文件）。

**Codex（个人级技能）**：将整个文件夹复制到 `%USERPROFILE%\.agents\skills\`，最终路径为 `%USERPROFILE%\.agents\skills\antigravity-windows-setup\SKILL.md`。如果只希望在某个项目使用，可放到项目的 `.agents\skills\` 下。重新打开一个 Codex 会话，输入：

> $antigravity-windows-setup 请按此技能帮助我在 Windows 安装并登录 Antigravity。我的电脑已运行代理软件，希望 TUN 保持关闭。先核查我的实际使用资格和本地端口，再逐步操作；不要修改系统代理，完成后创建带官方图标的桌面快捷方式。

如果客户端未识别技能，直接把整个解压目录提供给 Agent，要求先阅读 SKILL.md，再逐步执行；或者自己阅读 SKILL.md 手动完成。其他 Agent 的技能目录按各自官方说明配置。

## 直接手动使用

阅读 SKILL.md 的第 0–7 节。在符合服务条件且模型对话已成功后，可在此目录的 PowerShell 中执行 ` .\scripts\create-launcher.ps1 -Port 10808 `（端口按实际值修改）。若策略不允许脚本执行，按 SKILL.md 中的说明手动创建，不修改执行策略。

免费个人 Google 账号可以使用 Antigravity，但需要符合官方年龄、账号和实际地区条件。本包不提供 VPN、账号、凭证或地区绕过功能。脚本未在 Windows 环境实机验证；请核对所有运行结果。
