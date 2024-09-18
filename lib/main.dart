import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/home1.dart';
import 'package:smartqr/pages/home/home2.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart QR',
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const SplashScreen(), // Utilisez SplashScreen comme écran d'accueil
    );
  }
}
