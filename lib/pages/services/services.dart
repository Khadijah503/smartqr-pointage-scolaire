import 'package:flutter/material.dart';
import 'package:smartqr/pages/services/PagesServices/historique.dart';
import 'package:smartqr/pages/services/PagesServices/notif.dart';
import 'package:smartqr/pages/services/PagesServices/stats.dart';
import 'package:smartqr/pages/services/PagesServices/today.dart';

class ServicesPage extends StatefulWidget {
  const ServicesPage({super.key});

  @override
  State<ServicesPage> createState() => _ServicesPageState();
}

class _ServicesPageState extends State<ServicesPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background content
          Padding(
            padding: const EdgeInsets.only(top: 150, left: 10),
            child: Column(
              children: [
                // Historique section
                GestureDetector(
                  onTap: () {
                    // Action à effectuer lors du tap sur l'image Historique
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
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 30),

                // Services section
                GestureDetector(
                  onTap: () {
                    // Action à effectuer lors du tap sur l'image Statistiques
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
                        height: 235,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/stats.png"),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          // Overlay content (Paramètres and Rapports)
          Padding(
            padding: const EdgeInsets.only(top: 150, left: 205),
            child: Column(
              children: [
                // Paramètres section
                GestureDetector(
                  onTap: () {
                    // Action à effectuer lors du tap sur l'image Notifications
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
                        height: 250,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/msg.png"),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 5),

                // Rapports section
                GestureDetector(
                  onTap: () {
                    // Action à effectuer lors du tap sur l'image Historique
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
                        height: 250,
                        decoration: BoxDecoration(
                          image: const DecorationImage(
                            image: AssetImage("assets/images/historique.png"),
                            fit: BoxFit.cover,
                          ),
                          borderRadius: BorderRadius.circular(10),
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
