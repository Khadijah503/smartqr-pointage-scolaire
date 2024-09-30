import 'package:flutter/material.dart';
import 'package:smartqr/pages/settings/settingsS.dart';

class ProfilPageP extends StatelessWidget {
  ProfilPageP({super.key});
  final TextEditingController nameController = TextEditingController();
  final TextEditingController surnameController = TextEditingController();
  final TextEditingController classController = TextEditingController();
  final TextEditingController matriculeController = TextEditingController();
  final TextEditingController contactController = TextEditingController();
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Mon Profil",
          style: TextStyle(color: Colors.black, fontSize: 20),
        ),
        backgroundColor: Colors.white,
        actions: [
          Padding(
              padding: const EdgeInsets.all(16),
              child: InkWell(
                  onTap: () {
                    Navigator.push(
                        context,
                        MaterialPageRoute(
                            builder: (context) => const settingsPageS()));
                  },
                  child: Image.asset(
                    "assets/images/settings.png",
                    width: 30,
                  )))
        ],
      ),
    );
  }
}
