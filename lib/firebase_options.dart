// File: lib/firebase_options.dart
// ignore_for_file: constant_identifier_names

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      return web;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError('iOS not configured yet.');
      case TargetPlatform.macOS:
        throw UnsupportedError('macOS not configured yet.');
      case TargetPlatform.windows:
        throw UnsupportedError('Windows not configured yet.');
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // 🔹 Android Configuration
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyDJGsN4Jg0gzCnew_L2cTegBC_jYAwl3dI",
    appId: "1:573870507249:android:4c80d08754f0984ddc1550",
    messagingSenderId: "573870507249",
    projectId: "store-a71a3",
    storageBucket: "store-a71a3.firebasestorage.app",
  );

  // 🔹 Web Configuration
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyDJGsN4Jg0gzCnew_L2cTegBC_jYAwl3dI",
    appId: "1:573870507249:web:2d7c0b6605a8a11cdc1550",
    messagingSenderId: "573870507249",
    projectId: "store-a71a3",
    authDomain: "store-a71a3.firebaseapp.com",
    storageBucket: "store-a71a3.firebasestorage.app",
  );
}
