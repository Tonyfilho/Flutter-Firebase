import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_e_firebase/myApp.dart';

import 'firebase_options.dart';

// ...

Future<void> main() async {
  ///Startando o Android antes do firebase
  WidgetsFlutterBinding.ensureInitialized();

  ///android\app\build.gradle.kts
  ///
  
  ///Startando o Firebase
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(MyApp());
}
