// File: lib/firebase_options.dart

import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart'
    show defaultTargetPlatform, TargetPlatform, kIsWeb;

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
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // ⚡ Web config
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: "AIzaSyDPZZvUOVPYcxlTNvvQi4le4N-v7QTaQjs",
    authDomain: "flutterintern-4249c.firebaseapp.com",
    projectId: "flutterintern-4249c",
    storageBucket: "flutterintern-4249c.appspot.com",
    messagingSenderId: "649285677954",
    appId: "1:649285677954:web:8c55b9006e0ea621e5959b",
    measurementId: "G-SVZSDTXH9C",
  );

  // ⚡ Android config
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: "AIzaSyDPZZvUOVPYcxlTNvvQi4le4N-v7QTaQjs",
    projectId: "flutterintern-4249c",
    storageBucket: "flutterintern-4249c.appspot.com",
    messagingSenderId: "649285677954",
    appId: "1:649285677954:android:8c55b9006e0ea621e5959b",
  );

  // ⚡ iOS config (bạn cần thay bằng giá trị thực từ Firebase Console)
  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: "AIzaSyDPZZvUOVPYcxlTNvvQi4le4N-v7QTaQjs",
    projectId: "flutterintern-4249c",
    storageBucket: "flutterintern-4249c.appspot.com",
    messagingSenderId: "649285677954",
    appId: "1:649285677954:ios:8c55b9006e0ea621e5959b",
    iosClientId: "YOUR_IOS_CLIENT_ID.apps.googleusercontent.com",
    iosBundleId: "com.example.flutterIntern",
  );
}
