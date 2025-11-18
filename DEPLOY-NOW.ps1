# Simple deployment script - Run this AFTER creating the GitHub repository

Write-Host "`n=== Deploying to GitHub Pages ===" -ForegroundColor Cyan
Write-Host ""

# Push to GitHub
Write-Host "Pushing code to GitHub..." -ForegroundColor Yellow
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`nSUCCESS! Code pushed to GitHub." -ForegroundColor Green
    Write-Host ""
    Write-Host "Now enabling GitHub Pages..." -ForegroundColor Yellow
    Start-Process "https://github.com/RawRaeTrix/portfoliocom/settings/pages"
    
    Write-Host ""
    Write-Host "INSTRUCTIONS:" -ForegroundColor Cyan
    Write-Host "1. In the browser window that opened:" -ForegroundColor White
    Write-Host "   - Select 'Deploy from a branch'" -ForegroundColor White
    Write-Host "   - Branch: main" -ForegroundColor White
    Write-Host "   - Folder: / (root)" -ForegroundColor White
    Write-Host "   - Click SAVE" -ForegroundColor White
    Write-Host ""
    Write-Host "2. Your site will be live in 1-2 minutes at:" -ForegroundColor White
    Write-Host "   https://RawRaeTrix.github.io/portfoliocom/" -ForegroundColor Green
} else {
    Write-Host "`nERROR: Could not push to GitHub." -ForegroundColor Red
    Write-Host "Make sure you've created the repository first!" -ForegroundColor Yellow
    Write-Host "Create it at: https://github.com/new?name=portfoliocom" -ForegroundColor Cyan
}

