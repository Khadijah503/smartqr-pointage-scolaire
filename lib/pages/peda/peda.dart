import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/PrincipalHomeStudent.dart';
import 'package:smartqr/pages/home/home2.dart';
import 'package:smartqr/pages/planning/planning.dart';
import 'package:smartqr/pages/profil/profiletu.dart';
import 'package:smartqr/pages/services/services.dart';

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
        type: BottomNavigationBarType.fixed,
        selectedItemColor: const Color.fromARGB(255, 88, 149, 199),
        items: [
          BottomNavigationBarItem(
            activeIcon: Image.asset(
              "assets/images/services2.png",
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
              "assets/images/planning2.png",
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
              "assets/images/profil2.png",
              height: 32,
            ),
            icon: Image.asset(
              "assets/images/profil.png",
              height: 20,
            ),
            label: "Profil",
          ),
          BottomNavigationBarItem(
            activeIcon: Image.asset(
              "assets/images/home2.png",
              height: 32,
            ),
            icon: Image.asset(
              "assets/images/home.png",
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
