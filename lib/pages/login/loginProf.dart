import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/PrincipalHome.dart';

class LoginPageProf extends StatelessWidget {
  LoginPageProf({super.key});

  // Controllers pour capturer les entrées utilisateur
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController MatriculeController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Connexion Professeur',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
            color: Color.fromARGB(255, 4, 31, 53),
          ),
        ),
        backgroundColor: const Color.fromARGB(255, 147, 173, 208),
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding global pour espacement
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Bienvenue,',
              style: TextStyle(
                fontSize: 50,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 60),
            const Text(
              'Adresse e-mail',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: emailController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Entrez votre e-mail',
                hintText: 'exemple@ept.sn',
              ),
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: 35),
            const Text(
              'Mot de passe',
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: passwordController,
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                labelText: 'Entrez votre mot de passe',
                hintText: '••••••••',
              ),
              obscureText: true, // Cache le mot de passe
            ),
            const SizedBox(height: 35),
            const Text(
              "Matricule",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: MatriculeController,
              decoration: const InputDecoration(
                labelText: "Entrez votre matricule",
                border: OutlineInputBorder(),
              ),
              obscureText: true,
            ),
            const SizedBox(height: 64),
            Center(
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => PrincipalHomePage()));
                },
                style: ElevatedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 50,
                    vertical: 15,
                  ),
                  backgroundColor: const Color.fromARGB(
                      255, 129, 157, 204), // Couleur du bouton
                ),
                child: const Text(
                  'Se connecter',
                  style: TextStyle(
                      fontSize: 18, color: Color.fromARGB(255, 0, 3, 6)),
                ),
              ),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
