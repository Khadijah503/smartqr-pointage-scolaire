import 'package:flutter/material.dart';
import 'package:smartqr/pages/profil/profiletu.dart';
import 'package:smartqr/pages/servicesEtu/PagesServices/historique.dart';
import 'package:smartqr/pages/servicesEtu/PagesServices/notif.dart';
import 'package:smartqr/pages/servicesEtu/PagesServices/stats.dart';
import 'package:smartqr/pages/servicesEtu/PagesServices/today.dart';

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        actions: [
          const Column(
            crossAxisAlignment: CrossAxisAlignment
                .start, // Aligne les textes verticalement à gauche
            children: [
              Text(
                "Khadidiatou DIOME",
                style: TextStyle(
                    fontSize: 16, fontWeight: FontWeight.bold, height: 2),
              ),
              Text(
                "DIC1 GIT",
                style: TextStyle(
                    fontSize: 14,
                    color: Colors.grey), // Style du texte "DIC1 GIT"
              ),
            ],
          ),
          const SizedBox(
            width: 20,
          ),
          InkWell(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (context) => ProfilPageS()),
              );
            },
            child: ClipOval(
              child: Image.asset(
                "assets/images/khadijah.jpeg",
                width: 60,
                height: 60,
                fit: BoxFit.cover,
              ),
            ),
          ),
          const SizedBox(
            width: 20,
          )
        ],
      ),
      body: Stack(
        children: [
          // Background content
          Padding(
            padding: const EdgeInsets.only(top: 100, left: 10),
            child: Column(
              children: [
                // Historique section
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const TodayPage()),
                    );
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Aujourd\'hui',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        width: 175,
                        height: 190,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/today.webp"),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: const Color.fromARGB(255, 229, 243, 252),
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 71, 142, 187)
                                  .withOpacity(0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                // Services section
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const StatistiquesPage()),
                    );
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Statistiques',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        width: 175,
                        height: 190,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/stats.png"),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: const Color.fromARGB(255, 229, 243, 252),
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 71, 142, 187)
                                  .withOpacity(0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.only(top: 100, left: 205),
            child: Column(
              children: [
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const NotificationsPage()),
                    );
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Notifications',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        width: 175,
                        height: 190,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/msg.png"),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: const Color.fromARGB(255, 229, 243, 252),
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 71, 142, 187)
                                  .withOpacity(0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),
                GestureDetector(
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                          builder: (context) => const HistoriquePage()),
                    );
                  },
                  child: Column(
                    children: [
                      const Text(
                        'Historique',
                        style: TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Container(
                        width: 175,
                        height: 190,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/historique.png"),
                          ),
                          borderRadius: BorderRadius.circular(10),
                          color: const Color.fromARGB(255, 229, 243, 252),
                          boxShadow: [
                            BoxShadow(
                              color: const Color.fromARGB(255, 71, 142, 187)
                                  .withOpacity(0.5),
                              blurRadius: 10,
                              offset: const Offset(0, 15),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
