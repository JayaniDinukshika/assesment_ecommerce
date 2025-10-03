import 'package:flutter/material.dart';
import '../widgets/app_header.dart';
import '../widgets/app_footer.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder cart items (replace with CartProvider data in a real app)
    final List<Map<String, dynamic>> cartItems = [
      {'title': 'Essence Mascara', 'price': 12.99, 'quantity': 2},
      {'title': 'Perfume Oil', 'price': 25.50, 'quantity': 1},
    ];

    return Scaffold(
      appBar: const AppHeader(
        title: 'Cart',
        titleColor: Colors.amber,
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(8.0),
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                final item = cartItems[index];
                return Card(
                  margin: const EdgeInsets.symmetric(vertical: 4.0),
                  child: ListTile(
                    leading: const Icon(Icons.local_mall, color: Colors.brown),
                    title: Text(item['title'] as String),
                    subtitle: Text(
                      'LKR ${(item['price'] as double).toStringAsFixed(2)} x ${item['quantity']}',
                    ),
                    trailing: Text(
                      'LKR ${((item['price'] as double) * (item['quantity'] as int)).toStringAsFixed(2)}',
                      style: const TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(context, '/checkout');
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.brown,
                minimumSize: const Size(double.infinity, 50),
              ),
              child: const Text(
                'Checkout',
                style: TextStyle(color: Colors.white, fontSize: 18),
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: AppFooter(currentIndex: 2),
    );
  }
}