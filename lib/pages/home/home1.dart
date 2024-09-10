import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/home2.dart';

//Page d'accueil
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Qr',
      home: Scaffold(
        backgroundColor: Color.fromARGB(255, 227, 234, 245),
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 147, 173, 208),
        ),
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'SmartQR',
                style: TextStyle(
                  fontSize: 50,
                  fontWeight: FontWeight.bold,
                  color: const Color.fromARGB(255, 147, 173, 208), //
                ),
              ),
              SizedBox(height: 30),
              Image.asset(
                'assets/images/logo.jpg',
              ),
              SizedBox(height: 30),
              OutlinedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => HomePage2(),
                    ),
                  );
                },
                style: OutlinedButton.styleFrom(
                    shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(20)),
                    backgroundColor: const Color.fromARGB(255, 147, 173, 208)),
                child: const Text(
                  "Get Started",
                  style: TextStyle(
                      fontSize: 30, color: Color.fromARGB(255, 24, 19, 153)),
                ),
              )
            ],
          ),
        ),
      ),
    );
  }
}
