# YAMI-CHAN PWA

Interactive Live2D character experience as a Progressive Web App (PWA).

## Features

- **Progressive Web App**: Installable on mobile and desktop
- **Offline Support**: Works offline with service worker caching
- **Live2D Character**: Interactive anime character with expressions
- **Voice Interaction**: Microphone input support
- **Camera Integration**: Optional camera peek feature
- **Responsive Design**: Optimized for mobile and desktop

## Setup

1. Install dependencies:
```bash
npm install
```

2. Run development server:
```bash
npm run dev
```

3. Open in browser:
```
http://localhost:3000
```

## PWA Installation

### On Mobile (Android/iOS)
1. Open the app in your mobile browser
2. Look for "Add to Home Screen" or "Install" option
3. Tap to install as a standalone app

### On Desktop (Chrome/Edge)
1. Open the app in your browser
2. Click the install icon in the address bar
3. Click "Install"

## Files

- `index.html` - Main application (unmodified from original)
- `manifest.json` - PWA manifest for installation
- `sw.js` - Service worker for offline support and caching
- `package.json` - Project metadata

## Technical Details

- **Service Worker**: Network-first caching strategy
- **Manifest**: Full PWA configuration with icons and metadata
- **Apple Support**: iOS home screen installation support
- **Offline**: Cached resources available when offline

## Browser Support

- Chrome/Edge 88+
- Firefox 87+
- Safari 15+ (iOS 15+)
- Opera 74+

## Notes

The original HTML content remains completely unmodified. PWA capabilities are added through:
1. Manifest file for installation metadata
2. Service worker for offline support
3. Meta tags for browser integration
4. Service worker registration script
