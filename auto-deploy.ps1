# Auto-deploy script for GitHub Pages
# This script will attempt to push your code and provide instructions

Write-Host "`nGitHub Pages Auto-Deployment Script" -ForegroundColor Cyan
Write-Host "=====================================`n" -ForegroundColor Cyan

# Step 1: Check if repository exists
Write-Host "Step 1: Checking repository..." -ForegroundColor Yellow
$repoUrl = "https://github.com/RawRaeTrix/portfoliocom"

try {
    $response = Invoke-WebRequest -Uri "$repoUrl" -Method Head -UseBasicParsing -ErrorAction SilentlyContinue
    if ($response.StatusCode -eq 200) {
        Write-Host "[OK] Repository exists!" -ForegroundColor Green
    }
} catch {
    Write-Host "[!] Repository not found. Creating it..." -ForegroundColor Yellow
    Write-Host "`nPlease:" -ForegroundColor Cyan
    Write-Host "1. The GitHub page should be open in your browser" -ForegroundColor White
    Write-Host "2. Click 'Create repository' (make sure it's PUBLIC)" -ForegroundColor White
    Write-Host "3. DO NOT initialize with README, .gitignore, or license" -ForegroundColor White
    Write-Host "4. Press Enter here after creating the repository..." -ForegroundColor Yellow
    Read-Host
}

# Step 2: Ensure remote is set
Write-Host "`nStep 2: Configuring remote..." -ForegroundColor Yellow
$remoteExists = git remote get-url origin 2>$null
if (-not $remoteExists) {
    git remote add origin https://github.com/RawRaeTrix/portfoliocom.git
    Write-Host "[OK] Remote added" -ForegroundColor Green
} else {
    Write-Host "[OK] Remote already configured" -ForegroundColor Green
}

# Step 3: Ensure on main branch
Write-Host "`nStep 3: Setting up branch..." -ForegroundColor Yellow
git branch -M main
Write-Host "[OK] Branch set to 'main'" -ForegroundColor Green

# Step 4: Push to GitHub
Write-Host "`nStep 4: Pushing to GitHub..." -ForegroundColor Yellow
$pushResult = git push -u origin main 2>&1

if ($LASTEXITCODE -eq 0) {
    Write-Host "[OK] Code pushed successfully!" -ForegroundColor Green
    
    # Step 5: Enable GitHub Pages
    Write-Host "`nStep 5: Setting up GitHub Pages..." -ForegroundColor Yellow
    Write-Host "Opening GitHub Pages settings..." -ForegroundColor Cyan
    Start-Process "https://github.com/RawRaeTrix/portfoliocom/settings/pages"
    
    Write-Host "`nFinal Steps:" -ForegroundColor Yellow
    Write-Host "1. In the GitHub Pages settings page that just opened:" -ForegroundColor White
    Write-Host "   - Under 'Source', select 'Deploy from a branch'" -ForegroundColor White
    Write-Host "   - Branch: 'main'" -ForegroundColor White
    Write-Host "   - Folder: '/ (root)'" -ForegroundColor White
    Write-Host "   - Click 'Save'" -ForegroundColor White
    Write-Host "`n2. Wait 1-2 minutes for deployment" -ForegroundColor White
    Write-Host "`nYour site will be live at:" -ForegroundColor Cyan
    Write-Host "   https://RawRaeTrix.github.io/portfoliocom/" -ForegroundColor Green
    
} else {
    Write-Host "[ERROR] Error pushing to GitHub" -ForegroundColor Red
    Write-Host $pushResult -ForegroundColor Red
    Write-Host "`nMake sure:" -ForegroundColor Yellow
    Write-Host "1. The repository exists at: $repoUrl" -ForegroundColor White
    Write-Host "2. You are logged into GitHub" -ForegroundColor White
    Write-Host "3. You have push access to the repository" -ForegroundColor White
}

Write-Host "`nDone!`n" -ForegroundColor Cyan

