import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:smartqr/pages/resto/resto.dart';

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
              top: 30,
              left: 20,
              child: Text(
                "Que voulez-vous parcourir ?",
                style: TextStyle(fontSize: 25, fontWeight: FontWeight.bold),
              )),
          const Positioned(
              top: 105,
              left: 110,
              child: Text(
                "Volet Pedagogique ",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              )),
          // Image en arrière-plan (décommenter pour utiliser)
          /*
          Image.asset(
            'assets/images/logo.jpg',
            width: double.infinity, // Remplir la largeur de l'écran
            height: double.infinity, // Remplir la hauteur de l'écran
            fit: BoxFit.cover, // Adapter l'image à l'écran
          ),
          */

          Positioned(
            top: 140,
            right: 40,
            child: Padding(
              padding: const EdgeInsets.only(left: 10, right: 10),
              child: Container(
                width: 300,
                height: 200,
                decoration: const BoxDecoration(
                    image: DecorationImage(
                  image: AssetImage("assets/images/peda.jpg"),
                  fit: BoxFit.cover,
                )),
              ),
            ),
          ),
          const Positioned(
              bottom: 300,
              left: 135,
              child: Text(
                "Restauration ",
                style: TextStyle(fontSize: 15, fontWeight: FontWeight.bold),
              )),
          Positioned(
            bottom: 100,
            right: 100,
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
                    width: 190,
                    height: 220,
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
