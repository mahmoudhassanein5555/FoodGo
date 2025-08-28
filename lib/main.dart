import 'package:birth_picker/birth_picker.dart';
import 'package:flutter/material.dart';

import 'package:foodgo/login.dart';

import 'package:foodgo/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await initializeDateFormatting();
  runApp(const MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home:
          // Orders(),
          PageView(children: const [SplashScreen(), Login()]),
    );
  }
}
