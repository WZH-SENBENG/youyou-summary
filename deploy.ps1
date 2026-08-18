$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $dir

# proxy & gh credential config (required for GitHub access)
$env:HTTPS_PROXY = "http://127.0.0.1:7895"
$env:HTTP_PROXY = "http://127.0.0.1:7895"
$env:GH_CONFIG_DIR = "$dir\.gh-config"
$gh = "C:\Program Files\GitHub CLI\gh.exe"
git config --local credential.helper ""
git config --local credential."https://github.com".helper "!`"$gh`" auth git-credential"

git add -A
$status = git status --porcelain
if (-not $status) { Write-Host 'no changes.'; exit 0 }

$msg = 'update ' + (Get-Date -Format 'yyyy-MM-dd HH:mm')
git commit -m $msg
git push origin main
if ($LASTEXITCODE -eq 0) {
  Write-Host 'pushed. live in ~1 min: https://wzh-senbeng.github.io/youyou-summary/'
}
