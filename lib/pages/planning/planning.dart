import 'package:flutter/material.dart';

class PlanningPage extends StatelessWidget {
  const PlanningPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Planning'),
        backgroundColor: Colors.white,
      ),
      body: const Center(child: Text('Page Planning')),
    );
  }
}
