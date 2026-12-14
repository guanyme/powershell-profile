# powershell-profile

⚙︎ Guany's PowerShell 7 profile for Windows and macOS

[简体中文](README.zh.md)

## Install

The `codex` function bypasses approvals and the sandbox. Review the [profile](Microsoft.PowerShell_profile.ps1) before you load it.

1. Open PowerShell 7 in the terminal you use. Run `$PROFILE.CurrentUserCurrentHost` to find the [profile path](https://learn.microsoft.com/en-us/powershell/module/microsoft.powershell.core/about/about_profiles). OneDrive can redirect the Documents folder on Windows.
2. Back up any existing profile. Create the parent directory if needed.
3. Copy [Microsoft.PowerShell_profile.ps1](Microsoft.PowerShell_profile.ps1) to the path from step 1. Restart PowerShell.

Configure [1Password SSH](https://www.1password.dev/ssh/get-started) in each machine's Git and SSH settings. Windows uses a named pipe. macOS uses a local socket.

## Usage

Run `Get-Command gp, gl, d` to check that PowerShell lists all three as functions.

| Command         | Action                                |
| --------------- | ------------------------------------- |
| `gp`            | Run `git push`.                       |
| `gl`            | Run `git pull`.                       |
| `d --port 5174` | Run `nr dev --port 5174`.             |
| `grt`           | Go to the root of the Git repository. |

## License

[MIT](LICENSE) © Guany
