import 'package:flutter/material.dart';
import 'package:smartqr/pages/login/loginProf.dart';
import 'package:smartqr/pages/login/loginStudent.dart';

class HomePage2 extends StatelessWidget {
  const HomePage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Accueil',
          style: TextStyle(
            fontSize: 30,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 4, 31, 53),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 147, 173, 208),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 50, left: 20, right: 20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment
                  .spaceBetween, // Espacement entre les éléments
              children: [
                Image.asset(
                  "assets/images/logo.jpg",
                  width: 130,
                  height: 160,
                ),
                const Text(
                  "SmartQr",
                  style: TextStyle(
                    fontSize: 50,
                    color: Color.fromARGB(255, 23, 91, 136),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(
            height: 100,
          ),

          //Choisir l'utilisateur
          const Text(
            "Connectez-vous en tant que :",
            style: TextStyle(
              fontSize: 20,
              color: Color.fromARGB(255, 23, 91, 136),
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(
            height: 50,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              Image.asset(
                "assets/images/logoProf.jpg",
                width: 120,
                height: 120,
              ),
              Image.asset(
                "assets/images/logoStudent.jpg",
                width: 120,
                height: 120,
              )
            ],
          ),
          //Types de users
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              //Bouton pour aller a la page de connexion prof
              OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => LoginPageProf()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                      shape: const ContinuousRectangleBorder()),
                  child: const Text(
                    " Professeur ",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(255, 23, 91, 136),
                      fontWeight: FontWeight.bold,
                    ),
                  )),

              //Bouton pour aller a la page de connexion eleve
              OutlinedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => LoginPageStudent()),
                    );
                  },
                  style: OutlinedButton.styleFrom(
                      shape: const ContinuousRectangleBorder()),
                  child: const Text(
                    "  Etudiant  ",
                    style: TextStyle(
                      fontSize: 20,
                      color: Color.fromARGB(255, 23, 91, 136),
                      fontWeight: FontWeight.bold,
                    ),
                  ))
            ],
          ),
          const SizedBox(
            height: 80,
          ),
        ],
      ),
    );
  }
}
