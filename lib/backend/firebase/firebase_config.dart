import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyArtQEfQ8eJaII60uLcxz53ckYeRFpvs1Q",
            authDomain: "motnafs.firebaseapp.com",
            projectId: "motnafs",
            storageBucket: "motnafs.firebasestorage.app",
            messagingSenderId: "89100089801",
            appId: "1:89100089801:web:045c2a3f6b1f853ddb5018",
            measurementId: "G-3W6QZR4HF2"));
  } else {
    await Firebase.initializeApp();
  }
}
