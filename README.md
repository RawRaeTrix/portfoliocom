# Portfolio Website

Professional Digital Portfolio of Ayush Sharma

## 🚀 GitHub Pages Deployment

This website is configured to be hosted on GitHub Pages.

### Setup Instructions

1. **Create a GitHub Repository**
   - Go to [GitHub](https://github.com) and create a new repository
   - Name it `portfoliocom` (or any name you prefer)

2. **Push to GitHub**
   ```bash
   git add .
   git commit -m "Initial commit: Portfolio website"
   git branch -M main
   git remote add origin https://github.com/YOUR_USERNAME/portfoliocom.git
   git push -u origin main
   ```

3. **Enable GitHub Pages**
   - Go to your repository on GitHub
   - Click on **Settings** tab
   - Scroll down to **Pages** section (in the left sidebar)
   - Under **Source**, select **Deploy from a branch**
   - Choose **main** branch and **/ (root)** folder
   - Click **Save**

4. **Access Your Website**
   - Your site will be available at: `https://YOUR_USERNAME.github.io/portfoliocom/`
   - It may take a few minutes for the site to be live after enabling Pages

### Custom Domain (Optional)

If you want to use a custom domain:
1. Create a file named `CNAME` in the root directory
2. Add your domain name (e.g., `www.yourdomain.com`)
3. Configure DNS settings with your domain provider

## 📁 Project Structure

```
portfoliocom/
├── index.html          # Main portfolio page
├── portfolio.html      # Original portfolio file
├── ayushport.jpg       # Profile photo
├── .gitignore          # Git ignore file
└── README.md           # This file
```

## 🛠️ Technologies Used

- HTML5
- CSS3
- JavaScript

## 📝 License

This project is open source and available for personal use.

