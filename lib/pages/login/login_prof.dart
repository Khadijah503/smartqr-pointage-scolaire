import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/PrincipalHomeProf.dart';

class LoginPageProf extends StatelessWidget {
  LoginPageProf({super.key});

  // Controllers pour capturer les entrées utilisateur
  final TextEditingController matriculeController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fond dégradé
      body: Container(
        color: Colors.white,
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Center(
                child: Image.asset(
                  "assets/images/compte.png",
                  width: 200,
                  height: 150,
                ),
              ),
              const SizedBox(height: 48),
              const Text(
                'Matricule',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 173, 115, 33), // Couleur marron
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: matriculeController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: 'Entrez votre matricule',
                  hintText: 'ex: P12345',
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.8), // Transparence
                ),
                keyboardType: TextInputType.text,
              ),
              const SizedBox(height: 35),
              const Text(
                'Adresse e-mail',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 173, 115, 33), // Couleur marron
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: emailController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: 'Entrez votre Email',
                  hintText: 'ex: khadijah@ept.sn',
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.8), // Transparence
                ),
                keyboardType: TextInputType.emailAddress,
              ),
              const SizedBox(height: 35),
              const Text(
                'Mot de passe',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 173, 115, 33), // Couleur marron
                ),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: passwordController,
                decoration: InputDecoration(
                  border: const OutlineInputBorder(),
                  labelText: 'Entrez votre mot de passe',
                  hintText: '••••••••',
                  filled: true,
                  fillColor: Colors.white.withOpacity(0.8), // Transparence
                ),
                obscureText: true,
              ),
              const SizedBox(height: 50),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    // Logique de connexion ici, puis navigation
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const PrincipalHomePageP(),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                    backgroundColor: const Color.fromARGB(
                        255, 173, 115, 33), // Couleur du bouton
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(30),
                    ),
                  ),
                  child: const Text(
                    'Se connecter',
                    style: TextStyle(
                      fontSize: 18,
                      color: Colors.white, // Couleur du texte
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
    );
  }
}
