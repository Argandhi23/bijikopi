import 'package:flutter/material.dart';
import 'package:project_bijikopi/models/product.dart';

class CartScreen extends StatelessWidget {
  final List<Product> cartItems;

  const CartScreen({super.key, required this.cartItems});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Keranjang Belanja'),
      ),
      body: cartItems.isEmpty
          ? const Center(
              child: Text('Keranjang masih kosong.', style: TextStyle(fontSize: 18, color: Colors.black54)),
            )
          : ListView.builder(
              itemCount: cartItems.length,
              itemBuilder: (context, index) {
                return ListTile(
                  leading: Image.asset(cartItems[index].imagePath, width: 50, height: 50, fit: BoxFit.cover),
                  title: Text(cartItems[index].name),
                  subtitle: Text(cartItems[index].price),
                  trailing: IconButton(
                    icon: Icon(Icons.delete_outline, color: Colors.red.shade800),
                    onPressed: () {
                      // Tambahkan logika untuk menghapus item di sini
                    },
                  ),
                );
              },
            ),
    );
  }
}