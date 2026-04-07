import 'package:flutter/material.dart';
import '../widget/custom_app_bar.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final username = ModalRoute.of(context)?.settings.arguments as String?;

    return Scaffold(
      appBar: const CustomAppBar(title: 'Profile Screen'),
      body: Center(
        child: Text(
          'Xin chào, ${username ?? "Khách"}!',
          style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
        ),
      ),
    );
  }
}
