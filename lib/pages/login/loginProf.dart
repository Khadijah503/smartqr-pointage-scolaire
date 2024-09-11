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
    var column = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'Bienvenue,',
          style: TextStyle(
            fontSize: 50,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 48),
        const Text(
          'Matricule',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: matriculeController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Entrez votre matricule',
            hintText: 'ex: P12345',
          ),
          keyboardType: TextInputType.text,
        ),
        const SizedBox(height: 35),
        const Text(
          'Adresse e-mail',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 8),
        TextField(
          controller: emailController,
          decoration: const InputDecoration(
            border: OutlineInputBorder(),
            labelText: 'Entrez votre Email',
            hintText: 'ex: khadijah@ept.sn',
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
        const SizedBox(height: 50),
        Center(
          child: ElevatedButton(
            onPressed: () {
              // Logique de connexion ici, puis navigation
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => PrincipalHomePageP(),
                ),
              );
            },
            style: ElevatedButton.styleFrom(
              padding: const EdgeInsets.symmetric(
                horizontal: 50,
                vertical: 15,
              ),
              backgroundColor:
                  const Color.fromARGB(255, 129, 157, 204), // Couleur du bouton
            ),
            child: const Text(
              'Se connecter',
              style: TextStyle(
                fontSize: 18,
                color: Color.fromARGB(255, 0, 3, 6),
              ),
            ),
          ),
        ),
      ],
    );
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Connexion Prof',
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
        child: column,
      ),
    );
  }
}
