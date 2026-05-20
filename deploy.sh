#!/bin/bash
# YAMI-CHAN PWA Quick Deploy Script

echo "🎌 YAMI-CHAN PWA Deployment Helper"
echo "=================================="
echo ""
echo "Choose your deployment platform:"
echo ""
echo "1) Vercel (Recommended)"
echo "2) Netlify"
echo "3) GitHub Pages"
echo "4) Cloudflare Pages"
echo "5) AWS S3 + CloudFront"
echo "6) View detailed guide"
echo ""
read -p "Enter your choice (1-6): " choice

case $choice in
  1)
    echo ""
    echo "📦 Vercel Deployment"
    echo "===================="
    echo ""
    echo "1. Install Vercel CLI:"
    echo "   npm i -g vercel"
    echo ""
    echo "2. Deploy:"
    echo "   vercel"
    echo ""
    echo "3. Follow the prompts"
    echo ""
    echo "Your app will be live at: https://yami-chan-pwa.vercel.app"
    ;;
  2)
    echo ""
    echo "🚀 Netlify Deployment"
    echo "====================="
    echo ""
    echo "1. Go to https://app.netlify.com/drop"
    echo "2. Drag and drop this folder"
    echo "3. Your app will be live immediately!"
    echo ""
    echo "Or connect your GitHub repo for automatic deployments"
    ;;
  3)
    echo ""
    echo "🐙 GitHub Pages Deployment"
    echo "=========================="
    echo ""
    echo "1. Push to GitHub:"
    echo "   git push origin master"
    echo ""
    echo "2. Enable GitHub Pages in repository settings"
    echo "3. Your app will be live at:"
    echo "   https://your-username.github.io/yami-chan-pwa"
    ;;
  4)
    echo ""
    echo "☁️  Cloudflare Pages Deployment"
    echo "==============================="
    echo ""
    echo "1. Go to https://pages.cloudflare.com"
    echo "2. Connect your GitHub repository"
    echo "3. Build command: echo 'Static PWA'"
    echo "4. Publish directory: ."
    echo "5. Deploy!"
    ;;
  5)
    echo ""
    echo "🏔️  AWS S3 + CloudFront"
    echo "======================="
    echo ""
    echo "1. Create S3 bucket:"
    echo "   aws s3 mb s3://yami-chan-pwa"
    echo ""
    echo "2. Upload files:"
    echo "   aws s3 sync . s3://yami-chan-pwa --delete"
    echo ""
    echo "3. Create CloudFront distribution"
    echo "4. Configure custom domain (optional)"
    ;;
  6)
    cat DEPLOYMENT.md
    ;;
  *)
    echo "Invalid choice"
    exit 1
    ;;
esac

echo ""
echo "For more details, see DEPLOYMENT.md"
