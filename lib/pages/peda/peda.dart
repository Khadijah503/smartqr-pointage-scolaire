import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/PrincipalHomeStudent.dart';

class PedaPage extends StatelessWidget {
  const PedaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: const Color.fromARGB(255, 147, 173, 208),
      ),
      body: Padding(
        padding: const EdgeInsets.all(40.0),
        child: Align(
          alignment: Alignment.bottomLeft,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start, // Alignement à gauche
            children: [
              // Premier Row pour les icones
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  InkWell(
                    onTap: () {
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PrincipalHomePage(),
                        ),
                      );
                    },
                    child: Container(
                      width: 40,
                      height: 60,
                      decoration: const BoxDecoration(
                        image: DecorationImage(
                          image: AssetImage("assets/images/home.png"),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  const Container(
                    width: 40,
                    height: 60,
                    decoration: const BoxDecoration(
                      image: DecorationImage(
                        image: AssetImage("assets/images/services.png"),
                      ),
                    ),
                  ), // Un espace entre les éléments
                ],
              ),

              // Deuxième Row pour ajouter "Accueil" et autres éléments
              const SizedBox(
                height: 5,
              ), // Un espace entre les deux Row
              const Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(
                    "Accueil",
                    style: TextStyle(
                      fontSize: 11,
                      color: Colors.black,
                    ),
                  ),
                  SizedBox(width: 10), // Un autre espace si nécessaire
                  // Tu peux ajouter d'autres éléments ici
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
