import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/PrincipalHomeStudent.dart';
import 'package:smartqr/pages/planning/planning.dart';
import 'package:smartqr/pages/profil/profiletu.dart';
import 'package:smartqr/pages/servicesEtu/services.dart';

class PedaPage extends StatefulWidget {
  const PedaPage({super.key});

  @override
  State<PedaPage> createState() => _PedaPageState();
}

class _PedaPageState extends State<PedaPage> {
  int selectedindex = 0;
  static final List<Widget> _widgetOptions = <Widget>[
    const ServicesPage(),
    const PlanningPage(),
    ProfilPageS(),
    const PrincipalHomePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(selectedindex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.white,
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color.fromARGB(255, 228, 161, 16),
        items: [
          BottomNavigationBarItem(
            activeIcon: Image.asset(
              "assets/images/services.png",
              height: 32,
            ),
            icon: Image.asset(
              "assets/images/services.png",
              height: 20,
            ),
            label: "Services",
          ),
          BottomNavigationBarItem(
            activeIcon: Image.asset(
              "assets/images/planning.png",
              height: 32,
            ),
            icon: Image.asset(
              "assets/images/planning.png",
              height: 20,
            ),
            label: "Planning",
          ),
          BottomNavigationBarItem(
            activeIcon: Image.asset(
              "assets/images/compte.png",
              height: 32,
            ),
            icon: Image.asset(
              "assets/images/compte.png",
              height: 20,
            ),
            label: "Profil",
          ),
          BottomNavigationBarItem(
            activeIcon: Image.asset(
              "assets/images/accueil.png",
              height: 32,
            ),
            icon: Image.asset(
              "assets/images/accueil.png",
              height: 20,
            ),
            label: "Accueil",
          ),
        ],
        currentIndex: selectedindex,
        onTap: (int index) {
          setState(() {
            selectedindex = index;
          });
        },
      ),
    );
  }
}
