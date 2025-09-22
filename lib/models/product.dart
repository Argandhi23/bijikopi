// abstract class tidak bisa diinstansiasi langsung, hanya sebagai blueprint.
abstract class Product {
  // 1. ENKAPSULASI: Properti dibuat private dengan underscore (_)
  final String _name;
  final String _price;
  final String _imagePath;
  final String _category;

  // Konstruktor untuk kelas dasar
  Product({
    required String name,
    required String price,
    required String imagePath,
    required String category,
  })  : _name = name,
        _price = price,
        _imagePath = imagePath,
        _category = category;

  // Getter publik untuk mengakses properti private dari luar kelas
  String get name => _name;
  String get price => _price;
  String get imagePath => _imagePath;
  String get category => _category;

  // Metode abstract untuk demonstrasi Polimorfisme
  String getTipe();
}

// 2. PEWARISAN (INHERITANCE): ProdukMakanan adalah turunan dari Produk
class ProdukMakanan extends Product {
  final bool _isSpicy; // Properti khusus makanan

  ProdukMakanan({
    required String name,
    required String price,
    required String imagePath,
    bool isSpicy = false, // Properti opsional
  }) : _isSpicy = isSpicy,
       super( // Memanggil konstruktor kelas induk
          name: name,
          price: price,
          imagePath: imagePath,
          category: 'Makanan', // Kategori sudah pasti 'Makanan'
        );

  bool get isSpicy => _isSpicy;

  // 3. POLIMORFISME: Mengimplementasikan metode dari kelas induk
  @override
  String getTipe() {
    return 'Ini adalah produk makanan.';
  }
}

// 2. PEWARISAN (INHERITANCE): ProdukMinuman adalah turunan dari Produk
class ProdukMinuman extends Product {
  final String _size; // Properti khusus minuman

  ProdukMinuman({
    required String name,
    required String price,
    required String imagePath,
    String size = 'Regular', // Properti opsional
  }) : _size = size,
       super( // Memanggil konstruktor kelas induk
          name: name,
          price: price,
          imagePath: imagePath,
          category: 'Minuman', // Kategori sudah pasti 'Minuman'
        );

  String get size => _size;

  // 3. POLIMORFISME: Mengimplementasikan metode dari kelas induk
  @override
  String getTipe() {
    return 'Ini adalah produk minuman.';
  }
}