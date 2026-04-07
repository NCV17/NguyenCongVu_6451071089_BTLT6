import 'package:flutter/material.dart';
import '../models/product.dart';
import '../widgets/product_card.dart';
import 'detail_screen.dart';

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  final List<Product> products = [
    Product(name: 'Sản phẩm A', price: 100.0),
    Product(name: 'Sản phẩm B', price: 250.0),
    Product(name: 'Sản phẩm C', price: 50.0),
    Product(name: 'Sản phẩm D', price: 300.0),
    Product(name: 'Sản phẩm E', price: 15.0),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('6451071089'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          final p = products[index];
          return ProductCard(
            product: p,
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (_) => DetailScreen(product: p),
                ),
              );
            },
          );
        },
      ),
    );
  }
}
