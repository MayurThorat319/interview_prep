import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../models/product_model.dart';
import '../providers/cart_provider.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  String selectedCategory = 'All';

  final products = const [
    Product(id: 1, name: 'Headphones', price: 1499, category: 'Electronics'),
    Product(id: 2, name: 'Smart Watch', price: 2499, category: 'Electronics'),
    Product(id: 3, name: 'Backpack', price: 799, category: 'Accessories'),
  ];

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartProvider>();

    final filteredProducts = selectedCategory == 'All'
        ? products
        : products.where((product) {
            return product.category == selectedCategory;
          }).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text('Cart (${cart.totalItems})'),
        actions: [
          IconButton(
            onPressed: cart.clearCart,
            icon: const Icon(Icons.delete_outline),
          ),
        ],
      ),

      body: Column(
        children: [
          DropdownButton<String>(
            value: selectedCategory,

            items: ['All', 'Electronics', 'Accessories'].map((category) {
              return DropdownMenuItem(value: category, child: Text(category));
            }).toList(),

            onChanged: (value) {
              setState(() {
                selectedCategory = value!;
              });
            },
          ),

          Expanded(
            child: ListView.builder(
              itemCount: filteredProducts.length,

              itemBuilder: (context, index) {
                final product = filteredProducts[index];

                return ListTile(
                  title: Text(product.name),
                  subtitle: Text('₹${product.price}'),

                  trailing: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      IconButton(
                        onPressed: () {
                          cart.removeProduct(product);
                        },
                        icon: const Icon(Icons.remove),
                      ),

                      Text('${cart.quantity(product.id)}'),

                      IconButton(
                        onPressed: () {
                          cart.addProduct(product);
                        },
                        icon: const Icon(Icons.add),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),

          Padding(
            padding: const EdgeInsets.all(16),
            child: Text(
              'Total: ₹${cart.totalPrice(products)}',
              style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }
}
