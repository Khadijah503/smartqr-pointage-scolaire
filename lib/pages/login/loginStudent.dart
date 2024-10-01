import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/PrincipalHomeStudent.dart';

class LoginPageStudent extends StatefulWidget {
  const LoginPageStudent({super.key});

  @override
  // ignore: library_private_types_in_public_api
  _LoginPageStudentState createState() => _LoginPageStudentState();
}

class _LoginPageStudentState extends State<LoginPageStudent> {
  // Controllers pour capturer les entrées utilisateur
  final TextEditingController emailController = TextEditingController();
  final TextEditingController passwordController = TextEditingController();
  final TextEditingController classeController = TextEditingController();

  // Liste des départements disponibles
  final List<String> departements = [
    'Tronc Commun',
    'GC',
    'GEM',
    'GIT',
    'AERO',
    'GI'
  ];
  // Variable pour stocker le département sélectionné
  String? selectedDepartement;

  // Liste des niveaux disponibles
  final List<String> niveau = [
    'TC1',
    'TC2',
    'DIC1',
    'DIC2',
    'DIC3',
  ];
  // Variable pour stocker le niveau sélectionné
  String? selectedLevel;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0), // Padding global pour espacement
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Image.asset(
                "assets/images/compte.png",
                width: 200,
                height: 100,
              ),
            ),
            const SizedBox(height: 40),
            const Text(
              'Département',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 173, 115, 33)),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedDepartement,
              hint: const Text('Choisissez votre département'),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10),
              ),
              items: departements.map((String option) {
                return DropdownMenuItem<String>(
                  value: option,
                  child: Text(option),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedDepartement = newValue; // Mise à jour de la sélection
                });
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Niveau',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 173, 115, 33)),
            ),
            const SizedBox(height: 8),
            DropdownButtonFormField<String>(
              value: selectedLevel,
              hint: const Text('Choisissez votre Niveau'),
              decoration: const InputDecoration(
                border: OutlineInputBorder(),
                contentPadding: EdgeInsets.symmetric(horizontal: 10),
              ),
              items: niveau.map((String option2) {
                return DropdownMenuItem<String>(
                  value: option2,
                  child: Text(option2),
                );
              }).toList(),
              onChanged: (String? newValue) {
                setState(() {
                  selectedLevel = newValue; // Mise à jour de la sélection
                });
              },
            ),
            const SizedBox(height: 20),
            const Text(
              'Adresse e-mail',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 173, 115, 33)),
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
            const SizedBox(height: 20),
            const Text(
              'Mot de passe',
              style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Color.fromARGB(255, 173, 115, 33)),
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
                        255, 173, 115, 33) // Couleur du bouton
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
            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
