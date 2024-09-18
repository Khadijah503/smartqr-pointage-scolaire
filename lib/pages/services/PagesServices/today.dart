import 'package:flutter/material.dart';

class TodayPage extends StatelessWidget {
  const TodayPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Cours de ce jour')),
      body: const Center(child: Text('Page Aujourd\'hui')),
    );
  }
}
