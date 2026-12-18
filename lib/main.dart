import 'package:flutter/material.dart';
import 'views/splash_screen_ui.dart';

void main() {
  runApp(const FlutterCarInstallmentApp());
}

class FlutterCarInstallmentApp extends StatefulWidget {
  const FlutterCarInstallmentApp({super.key});

  @override
  State<FlutterCarInstallmentApp> createState() => _FlutterCarInstallmentAppState();
}

class _FlutterCarInstallmentAppState extends State<FlutterCarInstallmentApp> {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'คำนวณงวดรถ',
      home: const SplashScreenUi(),
      theme: ThemeData(
        fontFamily: 'Kanit',
      ),
    );
  }
}