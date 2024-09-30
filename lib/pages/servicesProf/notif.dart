import 'package:flutter/material.dart';

class NotificationsProfPage extends StatelessWidget {
  const NotificationsProfPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Notifications')),
      body: const Center(child: Text('Page Notifications')),
    );
  }
}
