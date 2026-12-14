# powershell-profile

⚙︎ Guany 的 Windows 和 macOS PowerShell 7 配置

[English](README.md)

## 安装

`codex` 函数会跳过审批和沙箱。Windows 上的 `agy` 函数会自动添加 `--dangerously-skip-permissions`，跳过权限确认。加载前请先检查[配置文件](Microsoft.PowerShell_profile.ps1)。

1. 在常用终端打开 PowerShell 7。执行 `$PROFILE.CurrentUserCurrentHost` 查看[配置文件路径](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_profiles)。Windows 的 Documents 目录可能由 OneDrive 重定向。
2. 备份已有配置。如果上级目录不存在，先创建目录。
3. 将 [Microsoft.PowerShell_profile.ps1](Microsoft.PowerShell_profile.ps1) 复制到第一步显示的路径。重启 PowerShell。

在每台机器的 Git 和 SSH 设置中配置 [1Password SSH](https://www.1password.dev/ssh/get-started)。Windows 使用命名管道，macOS 使用本地套接字。

## 使用说明

在 Windows 上，如果存在 `$env:APPDATA\vite-plus\env.ps1`，配置会加载该脚本，启用 `vp` 别名和命令补全。只有检测到 `agy` 可执行文件时才会定义同名函数。

执行 `Get-Command gp, gl, d`，确认三个命令都显示为函数。

| 命令            | 作用                        |
| --------------- | --------------------------- |
| `gp`            | 执行 `git push`。           |
| `gl`            | 执行 `git pull`。           |
| `d --port 5174` | 执行 `nr dev --port 5174`。 |
| `grt`           | 进入 Git 仓库根目录。       |

## 使用许可

[MIT](LICENSE) © Guany
