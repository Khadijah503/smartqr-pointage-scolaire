import 'package:flutter/material.dart';
import 'package:smartqr/pages/home/home2.dart';

class PedaPage extends StatelessWidget {
  const PedaPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(
          backgroundColor: const Color.fromARGB(255, 147, 173, 208),
        ),
        body: Stack(children: [
          Positioned(
              bottom: 30,
              left: 20,
              child: Padding(
                  padding: EdgeInsets.all(10.0),
                  child: Container(
                    width: 30,
                    height: 50,
                    decoration: const BoxDecoration(
                        image: DecorationImage(
                            image: AssetImage("assets/images/home.png"))),
                  ))),
        ]));
  }
}
