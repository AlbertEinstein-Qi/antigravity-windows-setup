# 快捷方式补充说明

如果不使用 Skill 内的脚本，也可以手动创建。请先完成模型对话验证。

1. 新建一个普通用户可写的目录 `%LOCALAPPDATA%\Antigravity-ProxyLauncher`。
2. 用记事本创建 `launch.cmd`（保存类型选择所有文件），将端口按实际配置修改。此手动版假定默认安装路径，若不同需使用实际路径。

```bat
@echo off
setlocal
set "HTTP_PROXY=http://127.0.0.1:10808"
set "HTTPS_PROXY=http://127.0.0.1:10808"
set "ALL_PROXY=http://127.0.0.1:10808"
set "NO_PROXY=localhost,127.0.0.1,::1"
start "" "%LOCALAPPDATA%\Programs\antigravity\Antigravity.exe" --proxy-server="http://127.0.0.1:10808"
exit /b
```

3. 右键 `launch.cmd` → 显示更多选项（Win11）→ 发送到 → 桌面快捷方式；若系统菜单不同，右键桌面 → 新建 → 快捷方式，选择该 cmd 文件。
4. 在桌面将新快捷方式重命名为 `Antigravity (Proxy)`，右键 → 属性 → 快捷方式 → 更改图标 → 浏览 → 选择真实安装位置中的 `Antigravity.exe`，选择官方图标，应用。运行方式选择最小化。原程序图标和原快捷方式不受影响。
5. Win+D 返回桌面，F5 刷新。双击新图标，实际测试模型对话。如果图标仍不对，检查 `.lnk` 的属性，而非直接修改 cmd 文件图标。
6. 此手动方案与脚本生成方案任选其一，不要同时覆盖同名启动器。若已有旧启动器，先核对其用途并经本人同意后整理。
