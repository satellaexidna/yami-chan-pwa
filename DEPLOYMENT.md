# YAMI-CHAN PWA - Deployment Guide

This guide covers deploying the YAMI-CHAN PWA to permanent hosting platforms.

## Quick Deploy Options

### Option 1: Vercel (Recommended - Free & Fast)

1. **Create Vercel Account**
   - Go to https://vercel.com
   - Sign up with GitHub, GitLab, or Bitbucket

2. **Deploy via Git**
   - Push this repository to GitHub
   - Import project in Vercel dashboard
   - Vercel automatically detects `vercel.json` configuration
   - Deploy happens automatically on every push

3. **Custom Domain**
   - Add your domain in Vercel project settings
   - Update DNS records as instructed

**Pros:** Free tier, automatic deployments, excellent performance, built-in CDN

---

### Option 2: Netlify (Free & Easy)

1. **Create Netlify Account**
   - Go to https://netlify.com
   - Sign up with GitHub

2. **Deploy via Git**
   - Connect your GitHub repository
   - Netlify automatically detects `netlify.toml`
   - Automatic deployments on push

3. **Custom Domain**
   - Add domain in Netlify settings
   - Configure DNS

**Pros:** Free tier, drag-and-drop deployment, form handling, analytics

---

### Option 3: GitHub Pages (Free)

1. **Push to GitHub**
   ```bash
   git push origin master
   ```

2. **Enable GitHub Pages**
   - Go to repository Settings → Pages
   - Select "Deploy from a branch"
   - Choose "master" branch
   - Save

3. **Access at**
   ```
   https://your-username.github.io/yami-chan-pwa
   ```

**Pros:** Free, integrated with GitHub, no configuration needed

---

### Option 4: Cloudflare Pages (Free & Fast)

1. **Create Cloudflare Account**
   - Go to https://pages.cloudflare.com
   - Sign up

2. **Connect Repository**
   - Select your GitHub repository
   - Build command: `echo 'Static PWA'`
   - Publish directory: `.`
   - Deploy

3. **Custom Domain**
   - Add domain via Cloudflare
   - Configure DNS

**Pros:** Free, very fast CDN, DDoS protection

---

### Option 5: AWS S3 + CloudFront (Scalable)

1. **Create S3 Bucket**
   ```bash
   aws s3 mb s3://yami-chan-pwa
   ```

2. **Enable Static Website Hosting**
   - Bucket settings → Static website hosting
   - Index document: `index.html`
   - Error document: `index.html`

3. **Upload Files**
   ```bash
   aws s3 sync . s3://yami-chan-pwa --delete
   ```

4. **Create CloudFront Distribution**
   - Origin: S3 bucket
   - Default root object: `index.html`
   - Cache behaviors configured

**Pros:** Highly scalable, global CDN, enterprise-grade

---

## Deployment Checklist

- [ ] Git repository initialized and committed
- [ ] `vercel.json` or `netlify.toml` configured
- [ ] Service Worker (`sw.js`) configured correctly
- [ ] Manifest (`manifest.json`) valid
- [ ] All external CDN resources loading properly
- [ ] HTTPS enabled (automatic on most platforms)
- [ ] Custom domain configured (optional)
- [ ] DNS records updated (if using custom domain)
- [ ] Tested on mobile devices
- [ ] PWA installation working
- [ ] Offline functionality verified

## Testing After Deployment

1. **Visit your live URL**
2. **Test PWA Installation**
   - Desktop: Look for install button in address bar
   - Mobile: Look for "Add to Home Screen" option
3. **Test Offline Mode**
   - Install the app
   - Go offline (disable internet)
   - App should still work
4. **Test Service Worker**
   - Open DevTools → Application → Service Workers
   - Should show "activated and running"

## Environment Variables

If you add API keys or secrets in the future:

1. Add to `.env.local` (local development only)
2. Add to deployment platform's environment variables
3. Never commit `.env` files to git

## Troubleshooting

### Service Worker Not Registering
- Check browser console for errors
- Ensure site is served over HTTPS
- Clear browser cache and reinstall

### Manifest Not Loading
- Verify manifest.json is in root directory
- Check Content-Type header is `application/manifest+json`
- Validate JSON syntax

### External Resources Not Loading
- Check CORS headers on CDN resources
- Verify URLs are correct and accessible
- Check browser console for blocked resources

### App Not Installable
- Must be served over HTTPS
- Manifest must be valid
- Service Worker must be registered
- Icon must be at least 192x192px

## Continuous Deployment

All platforms support automatic deployments:

1. Make changes locally
2. Commit to git
3. Push to repository
4. Platform automatically deploys
5. Live within seconds

## Custom Domain Setup

### For Vercel/Netlify/Cloudflare Pages:
1. Add domain in platform dashboard
2. Update DNS records:
   - CNAME: your-domain.com → platform-domain
   - Or use nameservers provided

### For GitHub Pages:
1. Add CNAME file to repository with your domain
2. Update DNS CNAME record

## Performance Optimization

- Service Worker caches all assets
- CDN serves from nearest edge location
- Gzip compression enabled automatically
- Minified assets recommended for production

## Monitoring

Most platforms provide:
- Analytics dashboard
- Error tracking
- Performance metrics
- Deployment history

## Support

- **Vercel:** https://vercel.com/docs
- **Netlify:** https://docs.netlify.com
- **GitHub Pages:** https://docs.github.com/en/pages
- **Cloudflare Pages:** https://developers.cloudflare.com/pages
- **AWS S3:** https://docs.aws.amazon.com/s3/

## Next Steps

1. Choose your preferred platform
2. Follow the deployment steps above
3. Test the live application
4. Share your permanent URL!
