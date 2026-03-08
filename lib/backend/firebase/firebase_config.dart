import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyA3smLo2Sx7tQSF4hX5dhD6ksTSA8QWrt8",
            authDomain: "luvatfirst-392e5.firebaseapp.com",
            projectId: "luvatfirst-392e5",
            storageBucket: "luvatfirst-392e5.firebasestorage.app",
            messagingSenderId: "429418019039",
            appId: "1:429418019039:web:0913d7067c06634875116a"));
  } else {
    await Firebase.initializeApp();
  }
}
