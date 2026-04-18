// ignore_for_file: type=lint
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
      default:
        return web; // Por defecto usamos web para escritorio
    }
  }

  // TODAS LAS PLATAFORMAS APUNTANDO AL MISMO PROYECTO (ab10f)
  static const FirebaseOptions web = FirebaseOptions(
    apiKey: 'AIzaSyCjYhD4Mj7HHYcTG3F_G9MyU2pATXIYMk4',
    appId: '1:673795054814:web:fec8f17bb316b08640b64f',
    messagingSenderId: '673795054814',
    projectId: 'flutter-test-ab10f',
    authDomain: 'flutter-test-ab10f.firebaseapp.com',
    storageBucket: 'flutter-test-ab10f.firebasestorage.app',
  );

  static const FirebaseOptions android = FirebaseOptions(
    apiKey: 'AIzaSyCjYhD4Mj7HHYcTG3F_G9MyU2pATXIYMk4',
    appId: '1:673795054814:android:unificado', // ID genérico para pruebas
    messagingSenderId: '673795054814',
    projectId: 'flutter-test-ab10f',
    storageBucket: 'flutter-test-ab10f.firebasestorage.app',
  );

  static const FirebaseOptions ios = FirebaseOptions(
    apiKey: 'AIzaSyCjYhD4Mj7HHYcTG3F_G9MyU2pATXIYMk4',
    appId: '1:673795054814:ios:unificado',
    messagingSenderId: '673795054814',
    projectId: 'flutter-test-ab10f',
    storageBucket: 'flutter-test-ab10f.firebasestorage.app',
  );
}