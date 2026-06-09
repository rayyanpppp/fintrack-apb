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
        return ios;
      case TargetPlatform.macOS:
        return macos;
      case TargetPlatform.windows:
        return windows;
      default:
        throw UnsupportedError(
          'DefaultFirebaseOptions are not supported for this platform.',
        );
    }
  }

  // --- Web ---
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyBTBlrgqPX8fnTOUTzBTdWjy8LPrANnw18',
    appId: '1:197431300738:web:ab3db274612730f2a39a9b',
    messagingSenderId: '197431300738',
    projectId: 'pratikum-apb',
    authDomain: 'pratikum-apb.firebaseapp.com',
    databaseURL:
        'https://pratikum-apb-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'pratikum-apb.firebasestorage.app',
    measurementId: 'G-KD2XM449YR',
  );

  // --- Android ---
  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBTBlrgqPX8fnTOUTzBTdWjy8LPrANnw18',
    appId: '1:197431300738:android:5c1834e30c92d788a39a9b',
    messagingSenderId: '197431300738',
    projectId: 'pratikum-apb',
    databaseURL:
        'https://pratikum-apb-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'pratikum-apb.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyDya0uxbKvnjE4ZtPhF3Clr6tS0HP3fWWk',
    appId: '1:197431300738:ios:62c4140781733d60a39a9b',
    messagingSenderId: '197431300738',
    projectId: 'pratikum-apb',
    databaseURL:
        'https://pratikum-apb-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'pratikum-apb.firebasestorage.app',
    iosBundleId: 'com.example.catatanInvoiceBonFrontend',
  );

  // --- iOS ---

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyDya0uxbKvnjE4ZtPhF3Clr6tS0HP3fWWk',
    appId: '1:197431300738:ios:62c4140781733d60a39a9b',
    messagingSenderId: '197431300738',
    projectId: 'pratikum-apb',
    databaseURL:
        'https://pratikum-apb-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'pratikum-apb.firebasestorage.app',
    iosBundleId: 'com.example.catatanInvoiceBonFrontend',
  );

  // --- macOS ---

  static const FirebaseOptions windows = FirebaseOptions(
    apiKey: 'AIzaSyB1pnl-5JX10hi4mGZQ6QQyL_wy5Zq3lxk',
    appId: '1:197431300738:web:ab3db274612730f2a39a9b',
    messagingSenderId: '197431300738',
    projectId: 'pratikum-apb',
    authDomain: 'pratikum-apb.firebaseapp.com',
    databaseURL:
        'https://pratikum-apb-default-rtdb.asia-southeast1.firebasedatabase.app',
    storageBucket: 'pratikum-apb.firebasestorage.app',
    measurementId: 'G-KD2XM449YR',
  );

  // --- Windows (sama dengan Web) ---
}
