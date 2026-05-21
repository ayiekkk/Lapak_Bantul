import 'package:flutter/material.dart';
import 'package:lapak_bantul/screens/tax/detail.dart';
import 'package:lapak_bantul/home.dart';
import 'package:lapak_bantul/landing.dart';
import 'package:lapak_bantul/screens/tax/layanan_keliling.dart';
import 'package:lapak_bantul/screens/auth/login.dart';
import 'package:lapak_bantul/screens/tax/pbb.dart';
import 'package:lapak_bantul/screens/auth/register.dart';
import 'package:lapak_bantul/screens/splash/splash_screen.dart';
import 'package:lapak_bantul/main_navigation.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Lapak Bantul',
      debugShowCheckedModeBanner: false,
      home: const OnboardingScreen(),
    );
  }
}