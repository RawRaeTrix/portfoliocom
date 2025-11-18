# 🚀 Quick Deployment Guide

Your portfolio is ready to be deployed to GitHub Pages! Follow these steps:

## Step 1: Create GitHub Repository

1. Go to [GitHub](https://github.com/new)
2. Create a new repository named `portfoliocom` (or any name you prefer)
3. **DO NOT** initialize it with a README, .gitignore, or license (we already have these)

## Step 2: Push Your Code

Run these commands in your terminal (make sure you're in the project directory):

```bash
# Update git config with your actual GitHub email (if needed)
git config user.email "your-github-email@example.com"
git config user.name "Your Name"

# Add the remote repository (replace YOUR_USERNAME with your GitHub username)
git remote add origin https://github.com/YOUR_USERNAME/portfoliocom.git

# Push to GitHub
git branch -M main
git push -u origin main
```

## Step 3: Enable GitHub Pages

1. Go to your repository on GitHub: `https://github.com/YOUR_USERNAME/portfoliocom`
2. Click on **Settings** (top menu)
3. Scroll down to **Pages** in the left sidebar
4. Under **Source**, select:
   - Branch: **main**
   - Folder: **/ (root)**
5. Click **Save**

## Step 4: Access Your Website

Your portfolio will be live at:
**`https://YOUR_USERNAME.github.io/portfoliocom/`**

⏱️ **Note:** It may take 1-5 minutes for the site to be available after enabling Pages.

## ✅ That's It!

Your portfolio is now live on GitHub Pages. Every time you push changes to the `main` branch, your site will automatically update.

---

### Troubleshooting

- **Site not loading?** Wait a few minutes and refresh. GitHub Pages can take time to deploy.
- **404 Error?** Make sure `index.html` is in the root directory (it is!).
- **Images not showing?** Check that `ayushport.jpg` is committed and pushed to the repository.

