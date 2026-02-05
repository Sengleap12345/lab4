import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../models/cart_models.dart';
import 'cart_screen.dart';

class ProductScreen extends StatelessWidget {
  ProductScreen({super.key});

  final List<Map<String, String>> products = [
    {"name": "Apple", "image": "assets/images/apple.png"},
    {"name": "Banana", "image": "assets/images/banana.png"},
    {"name": "Orange", "image": "assets/images/orange.png"},
    {"name": "Mango", "image": "assets/images/mango.png"},
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartModel>();

    return Scaffold(
      appBar: AppBar(
        title: const Text("Products"),
        actions: [
          Stack(
            children: [
              IconButton(
                icon: const Icon(Icons.shopping_cart),
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => const CartScreen()),
                  );
                },
              ),
              Positioned(
                right: 8,
                top: 8,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.red,
                  child: Text(
                    cart.totalItems.toString(),
                    style: const TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
      body: ListView.builder(
        itemCount: products.length,
        itemBuilder: (context, index) {
          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              leading: Image.asset(
                products[index]["image"]!,
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              title: Text(products[index]["name"]!),
              trailing: ElevatedButton(
                child: const Text("Add"),
                onPressed: () {
                  context.read<CartModel>().addItem(products[index]["name"]!);
                },
              ),
            ),
          );
        },
      ),
    );
  }
}
