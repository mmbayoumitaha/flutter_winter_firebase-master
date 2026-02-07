import 'package:flutter/material.dart';
import 'package:flutter_winter_firebase/core/router/app_router.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(onGenerateRoute: AppRouter.onGenerateRoute);
  }
}
