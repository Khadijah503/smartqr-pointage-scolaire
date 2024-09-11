import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:smartqr/pages/peda/peda.dart';
import 'package:smartqr/pages/resto/resto.dart';
import 'package:qr_code_scanner/qr_code_scanner.dart';

class PrincipalHomePage extends StatelessWidget {
  const PrincipalHomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 147, 173, 208),
      ),
      backgroundColor: Colors.white, // Utilisez le background ici
      body: Stack(
        children: [
          const Positioned(
              top: 350,
              left: 20,
              child: Text(
                "Que voulez-vous parcourir ?",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              )),
          const Positioned(
              bottom: 125,
              left: 30,
              child: Text(
                "Volet Pedagogique ",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              )),
          Positioned(
            top: 420,
            child: Padding(
              padding: const EdgeInsets.only(right: 1),
              child: InkWell(
                onTap: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const PedaPage()));
                },
                child: Container(
                  width: 200,
                  height: 170,
                  decoration: const BoxDecoration(
                      image: DecorationImage(
                    image: AssetImage("assets/images/peda.jpg"),
                    fit: BoxFit.cover,
                  )),
                ),
              ),
            ),
          ),
          const Positioned(
              bottom: 125,
              right: 30,
              child: Text(
                "Restauration ",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              )),
          Positioned(
            top: 430,
            right: 5,
            child: Padding(
                padding: const EdgeInsets.only(left: 10, right: 10),
                child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const RestoPage()));
                  },
                  child: Container(
                    width: 140,
                    height: 160,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                      image: AssetImage("assets/images/resto.png"),
                      fit: BoxFit.cover,
                    )),
                  ),
                )),
          ),
        ],
      ),
    );
  }
}
