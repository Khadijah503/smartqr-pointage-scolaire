import 'package:flutter/material.dart';
import 'package:smartqr/pages/login/login_prof.dart';
import 'package:smartqr/pages/login/loginStudent.dart';
import 'package:google_fonts/google_fonts.dart';

class HomePage2 extends StatelessWidget {
  const HomePage2({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Fond d'écran avec image
          Image.asset(
            "assets/images/logo2.png",
            fit: BoxFit.cover,
            width: double.infinity,
            height: double.infinity,
          ),
          // Overlay pour adoucir l'image de fond
          Container(
            decoration: BoxDecoration(
              color: const Color.fromARGB(255, 241, 230, 216).withOpacity(0.3),
            ),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 30),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const SizedBox(height: 10),
                  // Logo et titre
                  Center(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        Text(
                          "SmartQr",
                          style: GoogleFonts.dancingScript(
                              textStyle: const TextStyle(
                            fontSize: 80,
                            color: Color.fromARGB(255, 152, 117, 89),
                            fontWeight: FontWeight.bold,
                          )),
                          textAlign: TextAlign.center,
                        ),
                      ],
                    ),
                  ),

                  const SizedBox(height: 330),

                  const SizedBox(height: 30),
                  // Boutons de connexion
                  _buildUserTypeButton(
                    context,
                    "Professeur",
                    "assets/images/logoProf.jpg",
                    () {
                      print('Bouton Professeur Pressé !'); // Pour tester
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => LoginPageProf()),
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  _buildUserTypeButton(
                    context,
                    "Étudiant",
                    "assets/images/logoStudent.jpg",
                    () {
                      print('Bouton Étudiant Pressé !'); // Pour tester
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const LoginPageStudent()),
                      );
                    },
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildUserTypeButton(BuildContext context, String title,
      String imagePath, VoidCallback onPressed) {
    return Container(
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color.fromARGB(255, 244, 234, 225),
            Color.fromARGB(255, 244, 234, 225)
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(15),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.8),
            spreadRadius: 5,
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onPressed,
          borderRadius: BorderRadius.circular(15),
          child: Padding(
            padding: const EdgeInsets.symmetric(vertical: 15, horizontal: 20),
            child: Row(
              children: [
                Image.asset(
                  imagePath,
                  width: 40,
                  height: 40,
                ),
                const SizedBox(width: 15),
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF3E2723),
                  ),
                ),
                const Spacer(),
                const Icon(
                  Icons.arrow_forward_ios,
                  color: Color(0xFF3E2723),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
