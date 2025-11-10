import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for windows - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.linux:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for linux - '
          'you can reconfigure this by running the FlutterFire CLI again.',
        );
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyDpHzPC3iAfijhBykZObVklhAqpdDcpBro',
    appId: '1:1056168539675:web:ff33cc5859eb842540eabe',
    messagingSenderId: '1056168539675',
    projectId: 'promododo-8f5dc',
    authDomain: 'promododo-8f5dc.firebaseapp.com',
    storageBucket: 'promododo-8f5dc.firebasestorage.app',
    measurementId: 'G-CVVFK143PN',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyDpHzPC3iAfijhBykZObVklhAqpdDcpBro',
    appId: '1:1056168539675:android:YOUR_ANDROID_APP_ID',
    messagingSenderId: '1056168539675',
    projectId: 'promododo-8f5dc',
    storageBucket: 'promododo-8f5dc.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDpHzPC3iAfijhBykZObVklhAqpdDcpBro',
    appId: '1:1056168539675:ios:YOUR_IOS_APP_ID',
    messagingSenderId: '1056168539675',
    projectId: 'promododo-8f5dc',
    storageBucket: 'promododo-8f5dc.firebasestorage.app',
    iosBundleId: 'com.promododo.mobile',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDpHzPC3iAfijhBykZObVklhAqpdDcpBro',
    appId: '1:1056168539675:macos:YOUR_MACOS_APP_ID',
    messagingSenderId: '1056168539675',
    projectId: 'promododo-8f5dc',
    storageBucket: 'promododo-8f5dc.firebasestorage.app',
    iosBundleId: 'com.promododo.mobile',
  );
}