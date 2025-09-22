// import 'package:flutter/material.dart';
// import 'package:project_bijikopi/models/product.dart'; // Pastikan ini mengarah ke file model yang benar
// import 'package:project_bijikopi/screens/cart_screen.dart';
// import 'package:project_bijikopi/screens/product_list_screen.dart';
// import 'package:project_bijikopi/widgets/category_card.dart';

// class HomeScreen extends StatefulWidget {
//   const HomeScreen({super.key});

//   @override
//   State<HomeScreen> createState() => _HomeScreenState();
// }

// class _HomeScreenState extends State<HomeScreen> {
//   // MASTER LIST SEMUA PRODUK
//   // KESALAHAN ADA DI SINI: Seharusnya List<Produk>, bukan List<Product>
//   final List<Product> allMenuItems = [
//     // Minuman
//     ProdukMinuman(
//       name: 'Espresso', 
//       price: 'Rp 15.000', 
//       imagePath: 'assets/menu_images/espresso.png',
//     ),
//     ProdukMinuman(
//       name: 'Matcha Latte', 
//       price: 'Rp 18.000', 
//       imagePath: 'assets/menu_images/matcha.png',
//     ),
    
//     // Makanan
//     ProdukMakanan(
//       name: 'Croissant', 
//       price: 'Rp 22.000', 
//       imagePath: 'assets/menu_images/croissant.png',
//     ),
//     ProdukMakanan(
//       name: 'Red Velvet Cake', 
//       price: 'Rp 12.000', 
//       imagePath: 'assets/menu_images/red_velvet.png',
//     ),
//   ];
  
//   // DAFTAR KATEGORI
//   final Map<String, String> categories = {
//     'Minuman': 'assets/categories/minuman.png', // Sediakan gambar untuk kategori
//     'Makanan': 'assets/categories/makanan.png', // Sediakan gambar untuk kategori
//   };

//   // State untuk keranjang belanja
//   final List<Product> cartItems = []; // Ini juga diubah menjadi Produk

//   void _addToCart(Product product) { // Dan parameter ini juga diubah menjadi Produk
//     setState(() {
//       cartItems.add(product);
//     });
//     ScaffoldMessenger.of(context).showSnackBar(
//       SnackBar(
//         backgroundColor: Colors.black,
//         content: Text('${product.name} berhasil ditambahkan', style: TextStyle(color: Colors.white)),
//         duration: const Duration(seconds: 1),
//       ),
//     );
//   }

//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         title: const Text('Biji Kopi Menu'),
//         actions: [
//           IconButton(
//             icon: Badge(
//               label: Text('${cartItems.length}'),
//               isLabelVisible: cartItems.isNotEmpty,
//               child: const Icon(Icons.shopping_cart_outlined),
//             ),
//             onPressed: () {
//               Navigator.push(
//                 context,
//                 MaterialPageRoute(
//                   builder: (context) => CartScreen(cartItems: cartItems),
//                 ),
//               );
//             },
//           ),
//         ],
//       ),
//       body: Padding(
//         padding: const EdgeInsets.all(16.0),
//         child: GridView.builder(
//           gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
//             crossAxisCount: 2, // 2 kategori per baris
//             crossAxisSpacing: 16,
//             mainAxisSpacing: 16,
//             childAspectRatio: 3 / 2, // Rasio kartu
//           ),
//           itemCount: categories.length,
//           itemBuilder: (context, index) {
//             String categoryName = categories.keys.elementAt(index);
//             String imagePath = categories.values.elementAt(index);
//             return CategoryCard(
//               categoryName: categoryName,
//               imagePath: imagePath,
//               onTap: () {
//                 Navigator.push(
//                   context,
//                   MaterialPageRoute(
//                     builder: (context) => ProductListScreen(
//                       categoryName: categoryName,
//                       allProducts: allMenuItems,
//                       onAddToCart: _addToCart,
//                     ),
//                   ),
//                 );
//               },
//             );
//           },
//         ),
//       ),
//     );
//   }
// }