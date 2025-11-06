
import 'package:firebase_core/firebase_core.dart';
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
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for ios - '
              'you can reconfigure this by running the FlutterFire CLI again.',
        );
      case TargetPlatform.macOS:
        throw UnsupportedError(
          'DefaultFirebaseOptions have not been configured for macos - '
              'you can reconfigure this by running the FlutterFire CLI again.',
        );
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
    apiKey: 'AIzaSyA6UTyZcXx7gaOhh5ZsuOCOwW3685Btrf8',
    appId: '1:245920188857:web:3988fc700e63b6c952ce68',
    messagingSenderId: '245920188857',
    projectId: 'my-ecommerce-app-sibulangcal',
    authDomain: 'my-ecommerce-app-sibulangcal.firebaseapp.com',
    storageBucket: 'my-ecommerce-app-sibulangcal.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyBVsXnA6-dFjgkvPPUhZWX6aFtO2tJkbY4',
    appId: '1:245920188857:android:1cec266b402b200152ce68',
    messagingSenderId: '245920188857',
    projectId: 'my-ecommerce-app-sibulangcal',
    storageBucket: 'my-ecommerce-app-sibulangcal.firebasestorage.app',
  );

}