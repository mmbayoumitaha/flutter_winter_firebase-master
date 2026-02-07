import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_winter_firebase/core/di/module.dart';
import 'package:flutter_winter_firebase/firebase_options.dart';
import 'package:flutter_winter_firebase/my_app.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  setupDependencies();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  runApp(const MyApp());
}
