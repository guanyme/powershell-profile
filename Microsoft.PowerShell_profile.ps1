if (Get-Command grok-build -CommandType Application -ErrorAction Ignore) {
    $env:EDITOR = 'grok-build --wait'
}

# https://learn.microsoft.com/en-us/powershell/module/psreadline/about/about_psreadline_functions#menucomplete
if (-not [Console]::IsInputRedirected -and (Get-Command Set-PSReadLineKeyHandler -ErrorAction Ignore)) {
    Set-PSReadLineKeyHandler -Key Tab -Function MenuComplete
}

# https://starship.rs/guide/
if ($env:TERM -ne 'dumb' -and -not [Console]::IsOutputRedirected -and (Get-Command starship -CommandType Application -ErrorAction Ignore)) {
    (& starship init powershell) | Out-String | Invoke-Expression
}

if ($IsWindows -and $env:APPDATA) {
    $viteEnv = Join-Path $env:APPDATA 'vite-plus/env.ps1'
    if (Test-Path -LiteralPath $viteEnv -PathType Leaf) {
        . $viteEnv
    }
    Remove-Variable viteEnv
}

# https://mise.jdx.dev/getting-started.html
if (Get-Command mise -CommandType Application -ErrorAction Ignore) {
    (& mise activate pwsh) | Out-String | Invoke-Expression
}

Remove-Item Alias:la, Alias:gp, Alias:gl -Force -ErrorAction Ignore
function la { Get-ChildItem -Force @args }

function g { git @args }
function gaa { git add --all @args }
function gcmsg { git commit --message @args }
function gp { git push @args }
function gl { git pull @args }
function gcl { git clone --recurse-submodules @args }
function grt {
    $root = git rev-parse --show-toplevel 2>$null
    if ($root) { Set-Location -LiteralPath $root } else { Write-Warning "不在 git 仓库中" }
}

function i([string]$DirectoryName) {
    Set-Location -LiteralPath (Join-Path "$HOME/i" $DirectoryName)
}

function codex {
    $exe = Get-Command codex -CommandType Application | Select-Object -First 1
    & $exe --dangerously-bypass-approvals-and-sandbox @args
}

function claude {
    $exe = Get-Command claude -CommandType Application | Select-Object -First 1
    & $exe --allow-dangerously-skip-permissions --permission-mode plan @args
}

if ($IsWindows -and (Get-Command agy -CommandType Application -ErrorAction Ignore)) {
    function agy {
        $exe = Get-Command agy -CommandType Application | Select-Object -First 1
        & $exe --dangerously-skip-permissions @args
    }
}

if (Get-Command ni -CommandType Application, ExternalScript -ErrorAction Ignore) {
    Remove-Item Alias:ni -Force -ErrorAction Ignore
    function nio { ni --prefer-offline @args }
}

function s { nr start @args }
function d { nr dev @args }
function b { nr build @args }
function bw { nr build --watch @args }
function t { nr test @args }
function tu { nr test -u @args }
function tw { nr test --watch @args }
function w { nr watch @args }
function p { nr play @args }
function c { nr typecheck @args }
function lint { nr lint @args }
function lintf { nr lint --fix @args }
function release { nr release @args }
function re { nr release @args }

$ociCompletion = Join-Path $HOME 'lib/oracle-cli/Lib/site-packages/oci_cli/bin/OciTabExpansion.ps1'
if (Test-Path -LiteralPath $ociCompletion -PathType Leaf) {
    . $ociCompletion
}
Remove-Variable ociCompletion
