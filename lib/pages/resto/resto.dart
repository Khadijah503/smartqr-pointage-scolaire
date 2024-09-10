import 'package:flutter/material.dart';

class RestoPage extends StatelessWidget {
  const RestoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text("Restauration"),
        backgroundColor: const Color.fromARGB(255, 147, 173, 208),
      ),
      body: Padding(
        padding: const EdgeInsets.all(26.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Text(
                "Bienvenue à la section Restauration",
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 20),
            Center(
              child: Image.asset(
                'assets/images/resto.png',
                width: 300,
                height: 200,
                fit: BoxFit.cover,
              ),
            ),
            const SizedBox(height: 20),
            const Text(
              "Description :",
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 10),
            const Text(
              "Ici, vous pouvez acheter,offrir et utilser vos tickets virtuels. "
              "Nos tickets sont variés, selon le type dont le petit déjeuner, le déjeuner et le dîner. "
              "N'oubliez pas de recharger votre compte pour profiter des repas.",
              style: TextStyle(fontSize: 16),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 241, 250, 252)),
                    onPressed: () {},
                    child: const Text(
                      "Acheter Tickets",
                      style: TextStyle(
                        color: Color.fromARGB(255, 147, 173, 208),
                        fontWeight: FontWeight.bold,
                      ),
                    )),
                ElevatedButton(
                    style: ElevatedButton.styleFrom(
                        backgroundColor:
                            const Color.fromARGB(255, 241, 250, 252)),
                    onPressed: () {},
                    child: const Text(
                      "Partager Tickets",
                      style: TextStyle(
                        color: Color.fromARGB(255, 147, 173, 208),
                        fontWeight: FontWeight.bold,
                      ),
                    ))
              ],
            ),
          ],
        ),
      ),
    );
  }
}
