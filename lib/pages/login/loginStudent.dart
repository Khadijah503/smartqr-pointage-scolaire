import 'package:flutter/material.dart';
import 'package:smartqr/Validator/validator.dart';
import 'package:smartqr/pages/home/PrincipalHomeStudent.dart';
import 'package:smartqr/pages/login/custumForm/custom_form.dart';

class LoginPageStudent extends StatefulWidget {
  const LoginPageStudent({super.key});

  @override
  _LoginPageStudentState createState() => _LoginPageStudentState();
}

class _LoginPageStudentState extends State<LoginPageStudent> {
  // Liste des départements disponibles
  final List<String> departements = [
    'Tronc Commun',
    'GC',
    'GEM',
    'GIT',
    'AERO',
    'GI'
  ];

  final List<String> niveau = [
    'TC1',
    'TC2',
    'DIC1',
    'DIC2',
    'DIC3',
  ];

  // Variable pour stocker le département et le niveau sélectionnés
  String? selectedDepartement;
  String? selectedLevel;

  final _formKey = GlobalKey<FormState>(); // Form key for validation

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        title: const Text('Login'),
      ),
      body: Form(
        key: _formKey,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16.0),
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
              labelWidget("Département"),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedDepartement,
                hint: const Text('Choisissez votre département'),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          width: 1, color: Color.fromARGB(255, 173, 115, 33))),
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
                    selectedDepartement =
                        newValue; // Mise à jour de la sélection
                  });
                },
                icon: const Icon(Icons.arrow_drop_down_circle,
                    color: Color.fromARGB(255, 173, 115, 33)),
                dropdownColor: Colors.white,
              ),
              const SizedBox(height: 20),
              labelWidget("Niveau"),
              const SizedBox(height: 8),
              DropdownButtonFormField<String>(
                value: selectedLevel,
                hint: const Text('Choisissez votre Niveau'),
                decoration: const InputDecoration(
                  border: OutlineInputBorder(),
                  contentPadding: EdgeInsets.symmetric(horizontal: 10),
                  focusedBorder: OutlineInputBorder(
                      borderSide: BorderSide(
                          width: 1, color: Color.fromARGB(255, 173, 115, 33))),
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
                icon: const Icon(Icons.arrow_drop_down_circle,
                    color: Color.fromARGB(255, 173, 115, 33)),
                dropdownColor: Colors.white,
              ),
              const SizedBox(height: 20),
              labelWidget("Adresse e-mail"),
              const SizedBox(height: 8),
              CustomFormField(
                hintText: "ex: khadijah@ept.sn",
                keyboardType: TextInputType.emailAddress,
                validator: (val) {
                  if (val == null || !val.isValidMail) {
                    return "Entrez un email valide"; // Return error message
                  }
                  return null; // Email is valid
                },
              ),
              const SizedBox(height: 20),
              labelWidget("Mot de passe"),
              const SizedBox(height: 8),
              const CustomFormField(
                hintText: '.........',
                obstext: true,
                /* validator: (val) {
                  if (val == null || !val.isValidPassword) {
                    return "Le mot de passe doit contenir au moins 8 caractères, une majuscule, un chiffre et un caractère spécial.";
                  }
                  return null; // Password is valid
                }, */
              ),
              const SizedBox(height: 50),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    if (_formKey.currentState!.validate()) {
                      // Only navigate if the form is valid
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => const PrincipalHomePage(),
                        ),
                      );
                    }
                  },
                  style: ElevatedButton.styleFrom(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 50,
                      vertical: 15,
                    ),
                    backgroundColor: const Color.fromARGB(
                        255, 173, 115, 33), // Couleur du bouton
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
      ),
    );
  }

  // Création d'un widget pour les labels
  Widget labelWidget(String name) {
    return Text(
      name,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color.fromARGB(255, 173, 115, 33),
      ),
    );
  }
}
