import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/home1.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Qr',
      home: HomePage(),
    );
  }
}
//Page de connexion/inscription



