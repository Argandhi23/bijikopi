import 'package:flutter/material.dart';
import 'package:project_bijikopi/models/product.dart';
import 'package:project_bijikopi/screens/product_detail_screen.dart';
import 'package:project_bijikopi/screens/product_detail_screen2.dart';
import 'package:project_bijikopi/widgets/menu_item_card.dart';

class ProductListScreen extends StatelessWidget {
  final String categoryName;
  final List<Product> allProducts;
  final Function(Product) onAddToCart;

  const ProductListScreen({
    super.key,
    required this.categoryName,
    required this.allProducts,
    required this.onAddToCart,
  });

  @override
  Widget build(BuildContext context) {
    // Saring produk berdasarkan kategori yang dipilih
    final filteredProducts = allProducts.where((product) => product.category == categoryName).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(categoryName),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(8),
        itemCount: filteredProducts.length,
        itemBuilder: (context, index) {
          final product = filteredProducts[index];
          return MenuItemCard(
            product: product,
            onAddToCart: () => onAddToCart(product),
            onTapCard: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => ProductDetailScreen2(
                    product: product,
                    onAddToCart: onAddToCart,
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}