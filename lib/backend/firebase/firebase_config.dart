import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/foundation.dart';

Future initFirebase() async {
  if (kIsWeb) {
    await Firebase.initializeApp(
        options: FirebaseOptions(
            apiKey: "AIzaSyCtkNBVKkR8BlT3P5QVx1uYoLyeXAExmLQ",
            authDomain: "project-summit-registration.firebaseapp.com",
            projectId: "project-summit-registration",
            storageBucket: "project-summit-registration.appspot.com",
            messagingSenderId: "482807016272",
            appId: "1:482807016272:web:60caf3c64c2bf2007dda55",
            measurementId: "G-PVSMQFM56W"));
  } else {
    await Firebase.initializeApp();
  }
}
