$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $dir

# proxy & gh config (required for GitHub access)
$env:HTTPS_PROXY = "http://127.0.0.1:7895"
$env:HTTP_PROXY = "http://127.0.0.1:7895"
$env:GH_CONFIG_DIR = "$dir\.gh-config"
$gh = "C:\Program Files\GitHub CLI\gh.exe"

git add -A
$status = git status --porcelain
if (-not $status) { Write-Host 'no changes.'; exit 0 }

$msg = 'update ' + (Get-Date -Format 'yyyy-MM-dd HH:mm')
git commit -m $msg

# push via gh token (credential helper doesn't work in sandbox)
$token = (& $gh auth token).Trim()
$pushUrl = "https://x-access-token:$token@github.com/WZH-SENBENG/youyou-summary.git"
git push $pushUrl main

if ($LASTEXITCODE -eq 0) {
  Write-Host 'pushed. live in ~1 min: https://wzh-senbeng.github.io/youyou-summary/'
}
