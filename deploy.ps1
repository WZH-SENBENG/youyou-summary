$ErrorActionPreference = 'Stop'
$dir = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $dir

git add -A
$status = git status --porcelain
if (-not $status) { Write-Host 'no changes.'; exit 0 }

$msg = 'update ' + (Get-Date -Format 'yyyy-MM-dd HH:mm')
git commit -m $msg
git push origin main
if ($LASTEXITCODE -eq 0) { Write-Host ('pushed. live in ~1 min: ' + (git remote get-url origin)) }
