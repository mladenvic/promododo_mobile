# Firebase Setup Guide for Promo Dodo

## ✅ Completed Configuration
Your Firebase project `promododo-8f5dc` has been configured in the Flutter app with the following settings:

- **Project ID**: `promododo-8f5dc`
- **API Key**: `AIzaSyDpHzPC3iAfijhBykZObVklhAqpdDcpBro`
- **Messaging Sender ID**: `1056168539675`
- **Storage Bucket**: `promododo-8f5dc.firebasestorage.app`
- **Auth Domain**: `promododo-8f5dc.firebaseapp.com`
- **Web App ID**: `1:1056168539675:web:ff33cc5859eb842540eabe`
- **Analytics Measurement ID**: `G-CVVFK143PN`

## 🚀 Next Steps Required

### 1. Add Android App to Firebase Project
1. Go to [Firebase Console](https://console.firebase.google.com/project/promododo-8f5dc)
2. Click "Add app" → Android
3. Enter package name: `com.promododo.mobile`
4. Download the generated `google-services.json`
5. Replace the placeholder file at `android/app/google-services.json`

### 2. Add iOS App to Firebase Project
1. In Firebase Console, click "Add app" → iOS
2. Enter bundle ID: `com.promododo.mobile`
3. Download the generated `GoogleService-Info.plist`
4. Replace the placeholder file at `ios/Runner/GoogleService-Info.plist`

### 3. Enable Required Firebase Services

#### Authentication
```bash
# In Firebase Console → Authentication → Sign-in method, enable:
- Email/Password
- Google
- Phone
```

#### Firestore Database
```bash
# In Firebase Console → Firestore Database:
1. Create database in production mode
2. Set up the following collections:
   - users
   - campaigns
   - wishlist
   - user_tokens
```

#### Storage
```bash
# In Firebase Console → Storage:
1. Enable Firebase Storage
2. Set up security rules for image uploads
```

#### Cloud Messaging
```bash
# In Firebase Console → Cloud Messaging:
1. Already enabled with your configuration
2. Set up APNs key for iOS (in project settings)
```

#### Analytics
```bash
# Already configured with measurement ID: G-CVVFK143PN
```

### 4. Update Android Configuration

Edit `android/app/build.gradle`:
```gradle
android {
    compileSdkVersion 34

    defaultConfig {
        applicationId "com.promododo.mobile"
        minSdkVersion 21
        targetSdkVersion 34
        multiDexEnabled true
    }
}

dependencies {
    implementation 'com.google.firebase:firebase-bom:32.7.0'
    implementation 'com.google.firebase:firebase-analytics'
    implementation 'com.google.firebase:firebase-messaging'
}
```

Add to `android/build.gradle`:
```gradle
buildscript {
    dependencies {
        classpath 'com.google.gms:google-services:4.4.0'
    }
}
```

Add to `android/app/build.gradle`:
```gradle
apply plugin: 'com.google.gms.google-services'
```

### 5. Update iOS Configuration

Edit `ios/Runner/Info.plist`:
```xml
<key>CFBundleURLTypes</key>
<array>
    <dict>
        <key>CFBundleURLName</key>
        <string>REVERSED_CLIENT_ID</string>
        <key>CFBundleURLSchemes</key>
        <array>
            <string>YOUR_REVERSED_CLIENT_ID</string>
        </array>
    </dict>
</array>
```

### 6. Firestore Security Rules

Set up security rules in Firestore:

```javascript
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // Users can read/write their own profile
    match /users/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }

    // Campaigns are readable by all authenticated users
    match /campaigns/{campaignId} {
      allow read: if request.auth != null;
      allow write: if false; // Only admin writes
    }

    // Users can read/write their own wishlist
    match /wishlist/{wishlistId} {
      allow read, write: if request.auth != null && resource.data.userId == request.auth.uid;
    }

    // User tokens for notifications
    match /user_tokens/{userId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

### 7. Firebase Storage Rules

```javascript
rules_version = '2';
service firebase.storage {
  match /b/{bucket}/o {
    match /campaigns/{allPaths=**} {
      allow read: if request.auth != null;
      allow write: if false; // Only admin uploads
    }

    match /user_uploads/{userId}/{allPaths=**} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 🧪 Testing the Setup

### 1. Run the App
```bash
cd C:\Code Repository\promododo_mobile
flutter pub get
flutter run
```

### 2. Test Authentication
- Try registering with email/password
- Test Google Sign-in
- Test phone number verification

### 3. Test Firestore
- Check if user profiles are created
- Verify data syncing works

### 4. Test Notifications
- Grant notification permissions
- Test push notification delivery

## 🔧 Troubleshooting

### Common Issues

1. **Build Errors**: Ensure all dependencies are properly added to build.gradle files
2. **Authentication Fails**: Check if sign-in methods are enabled in Firebase Console
3. **Firestore Permission Denied**: Verify security rules are correctly configured
4. **iOS Build Issues**: Ensure GoogleService-Info.plist is properly added to Xcode project

### Debug Commands
```bash
# Clean and rebuild
flutter clean
flutter pub get
flutter run

# Check Firebase connection
flutter packages pub run firebase_core:firebase_core_web
```

## 📱 Platform-Specific Notes

### Android
- Minimum SDK: 21
- Target SDK: 34
- MultiDex enabled for Firebase dependencies

### iOS
- Minimum iOS version: 12.0
- APNs configuration required for notifications
- URL schemes must be configured for Google Sign-in

## 🚀 Ready for Production

Once all steps are completed, your Promo Dodo app will have:

✅ **Complete Firebase Integration**
✅ **Multi-platform Authentication**
✅ **Real-time Database**
✅ **Push Notifications**
✅ **File Storage**
✅ **Analytics Tracking**

The app is now ready for development, testing, and production deployment!

---

**Need Help?**
- Check Firebase Console logs for specific error messages
- Review Flutter Firebase documentation
- Ensure all configuration files match your Firebase project settings