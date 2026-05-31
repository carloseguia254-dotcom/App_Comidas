import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyA_gBQ180IftjhGJa9nzYvyMvTbD3Dq2cc",
            authDomain: "app-comida-8fb22.firebaseapp.com",
            projectId: "app-comida-8fb22",
            storageBucket: "app-comida-8fb22.firebasestorage.app",
            messagingSenderId: "630057203111",
            appId: "1:630057203111:web:7d15ebe119e96da9f83282"));
  } else {
    await Firebase.initializeApp();
  }
}
