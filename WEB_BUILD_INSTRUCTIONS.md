# Web Build Instructions for Promo Dodo

This document provides instructions for building and running the Promo Dodo app in a web browser.

## Prerequisites

Before building for web, ensure you have:

1. **Flutter SDK** installed (version 3.0.0 or higher)
   ```bash
   flutter --version
   ```

2. **Web support enabled** in Flutter
   ```bash
   flutter config --enable-web
   ```

3. **Chrome browser** installed (for testing)

## Building the Web App

### Development Build

For development with hot-reload:

```bash
# Run in Chrome browser
flutter run -d chrome

# Or use the Makefile command
make run-web
```

### Production Build

For a production-optimized build:

```bash
# Build with release mode
flutter build web --release

# Or use the Makefile command
make build-web-release
```

The built files will be in the `build/web` directory.

### Build Options

**HTML Renderer** (better compatibility, smaller bundle):
```bash
flutter build web --web-renderer html
make build-web-html
```

**CanvasKit Renderer** (better graphics performance):
```bash
flutter build web --web-renderer canvaskit
make build-web-release
```

**Auto Renderer** (Flutter chooses based on device):
```bash
flutter build web --web-renderer auto
```

## Running Locally

### Option 1: Flutter Web Server
```bash
flutter run -d web-server --web-port 8080
make run-web-server
```

Then open: http://localhost:8080

### Option 2: Using a Local Server

After building, serve the `build/web` directory:

**With Python:**
```bash
cd build/web
python -m http.server 8080
```

**With Node.js (http-server):**
```bash
npm install -g http-server
cd build/web
http-server -p 8080
```

**With PHP:**
```bash
cd build/web
php -S localhost:8080
```

## Platform-Specific Considerations

The app has been configured to handle web-specific limitations:

### Features Not Available on Web

1. **Google Mobile Ads** - AdMob is not supported on web
2. **Local Notifications** - flutter_local_notifications doesn't work on web
   - Firebase Cloud Messaging can still send browser notifications
3. **Background Message Handler** - Limited on web due to browser restrictions

### Features with Limitations

1. **Location Services** - Requires browser permission
2. **File Storage** - Uses browser storage instead of device storage
3. **Push Notifications** - Requires user permission and HTTPS

## Firebase Configuration

The app is already configured with Firebase for web. The Firebase config is in:
- `lib/config/firebase_config.dart` - Contains web credentials
- `web/index.html` - Includes Firebase SDK scripts

## Deployment

### Deploy to Firebase Hosting

1. Install Firebase CLI:
   ```bash
   npm install -g firebase-tools
   ```

2. Login to Firebase:
   ```bash
   firebase login
   ```

3. Initialize Firebase (if not already done):
   ```bash
   firebase init hosting
   ```
   - Select your Firebase project: `promododo-8f5dc`
   - Set public directory to: `build/web`
   - Configure as single-page app: Yes
   - Don't overwrite index.html

4. Build and deploy:
   ```bash
   flutter build web --release
   firebase deploy --only hosting
   ```

### Deploy to Other Platforms

The `build/web` directory contains static files that can be deployed to:
- Netlify
- Vercel
- GitHub Pages
- AWS S3 + CloudFront
- Any static hosting service

## Troubleshooting

### Build Errors

**"flutter: command not found"**
- Install Flutter SDK and add it to your PATH

**"Chrome device not found"**
- Install Chrome browser
- Or use: `flutter run -d web-server`

**Firebase initialization errors**
- Check that Firebase SDK scripts are loaded in `web/index.html`
- Verify Firebase credentials in `lib/config/firebase_config.dart`

### Runtime Errors

**White screen on load**
- Check browser console for errors
- Ensure `--base-href` is correct if deploying to subdirectory
- Clear browser cache

**Firebase errors**
- Ensure Firebase project is configured for web
- Check Firebase console for proper authentication setup

**CORS errors**
- Configure CORS in Firebase Storage rules
- Use a proper web server (not file:// protocol)

## Testing

Run the app in different browsers:

```bash
# Chrome (default)
flutter run -d chrome

# Edge
flutter run -d edge

# Other browsers via web-server
flutter run -d web-server
```

## Performance Optimization

For better performance:

1. **Enable caching** - Configure service worker
2. **Use CanvasKit** for better graphics (larger bundle)
3. **Use HTML renderer** for smaller bundle size
4. **Enable tree-shaking** (automatic in release mode)
5. **Optimize images** - Use WebP format where possible
6. **Enable compression** - Configure server to use gzip/brotli

## Resources

- [Flutter Web Documentation](https://docs.flutter.dev/platform-integration/web)
- [Firebase Hosting Guide](https://firebase.google.com/docs/hosting)
- [Flutter Web FAQ](https://docs.flutter.dev/platform-integration/web/faq)

## Quick Reference

Common commands:
```bash
# Development
make run-web              # Run in Chrome
make run-web-server       # Run on local server

# Building
make build-web            # Standard build
make build-web-release    # Production build with CanvasKit
make build-web-html       # Production build with HTML renderer

# Other
flutter clean             # Clean build files
flutter pub get           # Get dependencies
flutter doctor            # Check setup
```
