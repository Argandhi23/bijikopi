import 'package:flutter/material.dart';
import 'package:project_bijikopi/models/product.dart';

class MenuItemCard extends StatelessWidget {
  final Product product;
  final VoidCallback onAddToCart;
  final VoidCallback onTapCard; // Tambahkan callback untuk saat kartu di-tap

  const MenuItemCard({
    super.key, 
    required this.product, 
    required this.onAddToCart,
    required this.onTapCard, // Jadikan wajib diisi
  });

  @override
  Widget build(BuildContext context) {
    // Bungkus Card dengan InkWell agar bisa di-tap dan ada efek ripple
    return InkWell(
      onTap: onTapCard, // Panggil fungsi onTapCard saat diklik
      borderRadius: BorderRadius.circular(10),
      child: Card(
        color: Colors.white,
        margin: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
        elevation: 2,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Row(
            children: [
              ClipRRect(
                borderRadius: BorderRadius.circular(8),
                child: Image.asset(product.imagePath, width: 80, height: 80, fit: BoxFit.cover),
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(product.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(product.price, style: const TextStyle(fontSize: 16, color: Colors.black54)),
                  ],
                ),
              ),
              IconButton(
                style: IconButton.styleFrom(backgroundColor: Colors.black, foregroundColor: Colors.white),
                icon: const Icon(Icons.add_shopping_cart),
                onPressed: onAddToCart,
              ),
            ],
          ),
        ),
      ),
    );
  }
}