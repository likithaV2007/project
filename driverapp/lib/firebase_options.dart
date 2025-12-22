import 'package:firebase_core/firebase_core.dart' show FirebaseOptions;
import 'package:flutter/foundation.dart' show defaultTargetPlatform, kIsWeb, TargetPlatform;

class DefaultFirebaseOptions {
  static FirebaseOptions get currentPlatform {
    if (kIsWeb) {
      throw UnsupportedError('Web platform not configured');
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return android;
      case TargetPlatform.iOS:
        throw UnsupportedError('iOS platform not configured');
      default:
        throw UnsupportedError('Unsupported platform');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCBEYEr9RPI_uYUmBAmr6F7njX1ox0p6T8',
    appId: '1:239818896638:android:e003cde88ac3873a61e1af',
    messagingSenderId: '239818896638',
    projectId: 'driverapp-46efd',
    storageBucket: 'driverapp-46efd.firebasestorage.app',
  );
}
