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
      default:
        throw UnsupportedError('DefaultFirebaseOptions are not supported for this platform.');
    }
  }

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyC6M_8P8-EzS580npwOEfUjKCHeW2dh9_k',
    appId: '1:439957863878:android:227dc01c28076862f606c7',
    messagingSenderId: '439957863878',
    projectId: 'autovaule',
    storageBucket: 'autovaule.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyC6M_8P8-EzS580npwOEfUjKCHeW2dh9_k',
    appId: '1:439957863878:ios:227dc01c28076862f606c7',
    messagingSenderId: '439957863878',
    projectId: 'autovaule',
    storageBucket: 'autovaule.firebasestorage.app',
  );

  static const FirebaseOptions macos = FirebaseOptions(
    apiKey: 'AIzaSyC6M_8P8-EzS580npwOEfUjKCHeW2dh9_k',
    appId: '1:439957863878:ios:227dc01c28076862f606c7',
    messagingSenderId: '439957863878',
    projectId: 'autovaule',
    storageBucket: 'autovaule.firebasestorage.app',
  );

  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyC6M_8P8-EzS580npwOEfUjKCHeW2dh9_k',
    appId: '1:439957863878:web:4d169a7f04d59477f606c7',
    messagingSenderId: '439957863878',
    projectId: 'autovaule',
    storageBucket: 'autovaule.firebasestorage.app',
  );
}