import 'package:flutter/material.dart';
import '../widget/my_app_bar.dart';

class OrderScreen extends StatelessWidget {
  const OrderScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Extract the arguments from the current ModalRoute
    // settings and cast them as a Map.
    final Map<String, dynamic>? args = ModalRoute.of(context)?.settings.arguments as Map<String, dynamic>?;

    final int id = args?['id'] ?? 0;
    final String name = args?['name'] ?? 'Unknown';

    return Scaffold(
      appBar: const MyAppBar(),
      body: Center(
        child: Text(
          'Order #$id for $name',
          style: const TextStyle(fontSize: 24),
        ),
      ),
    );
  }
}
