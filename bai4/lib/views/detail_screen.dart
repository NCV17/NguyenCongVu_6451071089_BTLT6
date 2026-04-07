import 'package:flutter/material.dart';
import '../models/product.dart';
import '../utils/formatters.dart';

class DetailScreen extends StatelessWidget {
  final Product product;

  const DetailScreen({super.key, required this.product});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('6451071089'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('Tên sản phẩm: ${product.name}', style: const TextStyle(fontSize: 24)),
            const SizedBox(height: 16),
            Text('Giá: ${Formatters.formatPrice(product.price)}', style: const TextStyle(fontSize: 20)),
          ],
        ),
      ),
    );
  }
}
