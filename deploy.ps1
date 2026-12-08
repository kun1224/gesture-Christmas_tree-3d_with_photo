$OutputEncoding = [Console]::OutputEncoding = [System.Text.Encoding]::UTF8
Write-Host "===== Start update repo =====" -ForegroundColor Cyan
git pull origin main
git add .
$msg = Read-Host "Enter commit message"
git commit -m "$msg"
git push origin main
Write-Host "===== Push done, waiting for GitHub Pages =====" -ForegroundColor Green
