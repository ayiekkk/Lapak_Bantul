import 'package:flutter/material.dart';
import 'package:lapak_bantul/detail.dart';
import 'package:lapak_bantul/home.dart';
import 'package:lapak_bantul/landing.dart';
import 'package:lapak_bantul/layanan_keliling.dart';
import 'package:lapak_bantul/login.dart';
import 'package:lapak_bantul/pbb.dart';
import 'package:lapak_bantul/register.dart';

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
      home: const LoginPage(),
    );
  }
}