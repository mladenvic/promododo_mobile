# Build and Test Instructions

This guide will help you build and test the Promo Dodo app after the recent browser compatibility and navigation fixes.

## Prerequisites

Ensure you have:
- Flutter SDK installed (run `flutter --version` to check)
- Chrome browser installed for web testing
- Stable internet connection (for downloading dependencies)

## Step-by-Step Build Instructions

### 1. Navigate to Project Directory

```bash
cd /home/user/promododo_mobile
```

### 2. Clean Previous Builds (Recommended)

```bash
flutter clean
```

This removes old build artifacts and ensures a fresh build.

### 3. Get Dependencies

```bash
flutter pub get
```

This downloads all required packages from pubspec.yaml.

### 4. Generate Code Files (if needed)

```bash
flutter pub run build_runner build --delete-conflicting-outputs
```

This generates the `.g.dart` files for JSON serialization.

### 5. Verify Flutter Doctor

```bash
flutter doctor -v
```

Check that:
- Flutter is properly installed
- Chrome is detected for web development
- No critical issues are reported

### 6. Build for Web

Choose one of the following options:

#### Option A: Quick Development Build
```bash
flutter build web
```

#### Option B: Production Build with HTML Renderer (Smaller Bundle)
```bash
flutter build web --release --web-renderer html
```

#### Option C: Production Build with CanvasKit (Better Graphics)
```bash
flutter build web --release --web-renderer canvaskit
```

**Recommended:** Start with Option A for testing, then use Option B or C for production.

### 7. Expected Build Output

If successful, you should see:
```
✓ Built build/web
```

The build output will be in the `build/web` directory.

## Testing the Build

### Method 1: Run in Chrome (Development Mode with Hot Reload)

```bash
flutter run -d chrome
```

This will:
- Start the app in Chrome
- Enable hot reload (press 'r' to reload)
- Show console logs in terminal

### Method 2: Run on Web Server (Tests Production Build)

```bash
flutter run -d web-server --web-port 8080
```

Then open: http://localhost:8080

### Method 3: Serve Built Files with Python

```bash
cd build/web
python3 -m http.server 8080
```

Then open: http://localhost:8080

### Method 4: Using Makefile (Convenient)

```bash
# Run in Chrome with hot reload
make run-web

# Build for production
make build-web-release

# Run on web server
make run-web-server
```

## What to Test

### 1. Browser Compatibility (Critical)

✅ App loads without errors
✅ No console errors about google_mobile_ads
✅ No console errors about firebase_messaging
✅ Firebase initializes successfully
✅ Login/registration works

### 2. Navigation Flow (Fixed in this PR)

Test the complete onboarding flow:

1. **Registration**
   - Go to registration page
   - Create a new account
   - Should automatically proceed to profile setup

2. **Profile Setup**
   - Select a gender preference
   - Optionally enable location and select city
   - Click "Continue"
   - Should proceed to interests selection

3. **Interests Selection**
   - Select at least one interest category
   - Click "Complete Setup"
   - **CRITICAL TEST:** Should navigate to main app (not stay on interests page)

4. **Main App**
   - Should see the main navigation screen
   - Should not see profile setup again

### 3. Web-Specific Features

✅ Notifications gracefully degrade (no crashes)
✅ Firebase Cloud Messaging works (if configured)
✅ No mobile-specific errors in console
✅ Responsive layout works

## Expected Console Output

You should see:
```
✓ Firebase initialized
✓ Firebase Analytics enabled
✓ Local notifications are not supported on web (this is normal)
✓ No errors about MobileAds
```

## Common Build Errors and Solutions

### Error: "flutter: command not found"

**Solution:**
```bash
export PATH="$PATH:/path/to/flutter/bin"
# Or install Flutter: https://docs.flutter.dev/get-started/install
```

### Error: "Chrome not found"

**Solution:**
Install Chrome browser or use web-server mode:
```bash
flutter run -d web-server
```

### Error: "Failed to resolve dependencies"

**Solution:**
```bash
flutter pub cache clean
flutter pub get
```

### Error: "Firebase configuration missing"

**Solution:**
Check that `lib/config/firebase_config.dart` exists and contains valid credentials.

### Error: "Build failed with compilation errors"

**Solution:**
```bash
flutter clean
flutter pub get
flutter pub run build_runner clean
flutter pub run build_runner build --delete-conflicting-outputs
flutter build web
```

## Verification Checklist

After building and testing, verify:

- [ ] Build completes without errors
- [ ] App loads in browser
- [ ] No critical console errors
- [ ] Registration flow works
- [ ] Profile setup flow works
- [ ] **Navigation to main app works after completing profile setup**
- [ ] Login works for returning users
- [ ] Firebase authentication works
- [ ] Main navigation screen displays correctly

## Build Output Locations

- **Web build:** `build/web/`
- **Web entry point:** `build/web/index.html`
- **Generated files:** `lib/**/*.g.dart`

## Quick Build Command Summary

```bash
# Clean start
flutter clean && flutter pub get

# Development (fastest)
flutter run -d chrome

# Production build
flutter build web --release

# Test production build
cd build/web && python3 -m http.server 8080
```

## Performance Notes

**Initial Build:**
- First build may take 3-5 minutes
- Subsequent builds are much faster (30-60 seconds)

**Bundle Size:**
- HTML renderer: ~2-3 MB
- CanvasKit renderer: ~5-7 MB

## Next Steps After Successful Build

1. **Deploy to Firebase Hosting** (see WEB_BUILD_INSTRUCTIONS.md)
2. **Configure Firebase for production**
3. **Set up proper error tracking**
4. **Add analytics events**

## Getting Help

If you encounter issues:

1. Check Flutter doctor: `flutter doctor -v`
2. Check logs: `flutter run -d chrome --verbose`
3. Review console errors in Chrome DevTools (F12)
4. Verify all dependencies: `flutter pub deps`

## Changes Made in This Build

This build includes:

✅ **Browser Compatibility Fixes**
- Mobile-specific APIs wrapped in `kIsWeb` checks
- Firebase SDK scripts added to web/index.html
- Notification handler properly handles web platform

✅ **Navigation Fixes**
- Profile setup now properly loads user data
- Navigation stack properly cleared after onboarding
- Users successfully redirected to main app after setup

## Success Indicators

Build is successful if:
1. ✅ No compilation errors
2. ✅ App loads in browser
3. ✅ User can complete registration → profile setup → interests → main app
4. ✅ No critical errors in browser console
5. ✅ Firebase authentication works

---

**Last Updated:** November 10, 2025
**Branch:** claude/fix-browser-compatibility-011CUzVgKZEY6QX2KBndNaDm
**Commits:** Browser compatibility + Navigation fixes
