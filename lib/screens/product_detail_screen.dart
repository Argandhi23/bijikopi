// import 'package:flutter/material.dart';
// import 'package:project_bijikopi/models/product.dart';

// class ProductDetailScreen extends StatelessWidget {
//   final Product product;
//   final Function(Product) onAddToCart; // Menerima fungsi addToCart

//   const ProductDetailScreen({
//     super.key, 
//     required this.product, 
//     required this.onAddToCart,
//   });

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(product.name), // Judul AppBar sesuai nama produk
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(24.0),
//           child: Column(
//             crossAxisAlignment: CrossAxisAlignment.stretch, // Agar elemen memenuhi lebar
//             children: [
//               // Gambar Produk
//               ClipRRect(
//                 borderRadius: BorderRadius.circular(12),
//                 child: Image.asset(
//                   product.imagePath,
//                   height: 300,
//                   fit: BoxFit.cover,
//                 ),
//               ),
//               const SizedBox(height: 24),

//               // Nama Produk
//               Text(
//                 product.name,
//                 style: const TextStyle(
//                   fontSize: 28,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.black,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 8),

//               // Harga Produk
//               Text(
//                 product.price,
//                 style: const TextStyle(
//                   fontSize: 22,
//                   color: Colors.black54,
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 24),

//               // Deskripsi Produk (contoh)
//               const Text(
//                 'A fresh and delicious choice to brighten up your day. Made with high-quality ingredients and prepared with love by our expert baristas and chefs.',
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.black87,
//                   height: 1.5, // Jarak antar baris
//                 ),
//                 textAlign: TextAlign.center,
//               ),
//               const SizedBox(height: 48),

//               // Tombol Tambah ke Keranjang
//               ElevatedButton.icon(
//                 style: ElevatedButton.styleFrom(
//                   backgroundColor: Colors.black,
//                   foregroundColor: Colors.white,
//                   minimumSize: const Size(double.infinity, 50),
//                   shape: RoundedRectangleBorder(
//                     borderRadius: BorderRadius.circular(12),
//                   ),
//                   elevation: 5,
//                 ),
//                 onPressed: () {
//                   onAddToCart(product); // Memanggil fungsi addToCart dari HomeScreen
//                   Navigator.of(context).pop(); // Kembali ke HomeScreen setelah menambah
//                 },
//                 icon: const Icon(Icons.add_shopping_cart),
//                 label: const Text(
//                   'Add to Cart',
//                   style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }