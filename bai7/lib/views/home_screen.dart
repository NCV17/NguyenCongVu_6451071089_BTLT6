import 'package:flutter/material.dart';
import '../widget/my_app_bar.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const MyAppBar(),
      body: Center(
        child: ElevatedButton(
          onPressed: () {
            Navigator.pushNamed(
              context,
              '/order',
              arguments: {'id': 101, 'name': 'Alice'},
            );
          },
          child: const Text('View Order'),
        ),
      ),
    );
  }
}
