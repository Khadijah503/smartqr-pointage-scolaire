import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/home2.dart'; // Assurez-vous que le chemin est correct

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _navigateToHome();
  }

  void _navigateToHome() async {
    await Future.delayed(const Duration(seconds: 2));
    // ignore: use_build_context_synchronously
    Navigator.of(context).pushReplacement(
      MaterialPageRoute(
        builder: (context) => const HomePage2(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Welcome'), // Ajout d'un titre à l'AppBar
        backgroundColor: const Color.fromARGB(255, 147, 173, 208),
      ),
      backgroundColor: Colors.white,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset(
              'assets/images/logo.jpg',
              width: 500,
              height: 500,
              fit: BoxFit.cover, // Pour une meilleure gestion de l'image
            ),
            const SizedBox(height: 10),
            const Text(
              'SmartQR',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
                color: Color.fromARGB(255, 147, 173, 208),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
