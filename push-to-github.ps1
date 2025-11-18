# PowerShell script to push to GitHub after repository is created
# Run this script AFTER you've created the repository on GitHub

Write-Host "Pushing code to GitHub..." -ForegroundColor Green

# Check if remote exists
$remoteExists = git remote get-url origin 2>$null
if ($remoteExists) {
    Write-Host "Remote 'origin' is already configured." -ForegroundColor Yellow
} else {
    Write-Host "Adding remote 'origin'..." -ForegroundColor Cyan
    git remote add origin https://github.com/RawRaeTrix/portfoliocom.git
}

# Ensure we're on main branch
git branch -M main

# Push to GitHub
Write-Host "Pushing to GitHub..." -ForegroundColor Cyan
git push -u origin main

if ($LASTEXITCODE -eq 0) {
    Write-Host "`n✅ Success! Your code has been pushed to GitHub." -ForegroundColor Green
    Write-Host "`nNext steps:" -ForegroundColor Yellow
    Write-Host "1. Go to: https://github.com/RawRaeTrix/portfoliocom/settings/pages" -ForegroundColor White
    Write-Host "2. Under 'Source', select 'Deploy from a branch'" -ForegroundColor White
    Write-Host "3. Choose branch: 'main' and folder: '/ (root)'" -ForegroundColor White
    Write-Host "4. Click 'Save'" -ForegroundColor White
    Write-Host "`nYour site will be live at: https://RawRaeTrix.github.io/portfoliocom/" -ForegroundColor Cyan
} else {
    Write-Host "`n❌ Error pushing to GitHub." -ForegroundColor Red
    Write-Host "Make sure you've created the repository at: https://github.com/new" -ForegroundColor Yellow
    Write-Host "Repository name should be: portfoliocom" -ForegroundColor Yellow
}

