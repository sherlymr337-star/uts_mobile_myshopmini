import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

// Data
class Category {
  String name;
  IconData icon;
  Color color;
  Category(this.name, this.icon, this.color);
}

class Product {
  String name;
  int price;
  String category;
  Product(this.name, this.price, this.category);
}

List<Category> categories = [
  Category('Atasan', Icons.checkroom, Colors.pink),
  Category('Bawahan', Icons.shopping_bag, Colors.purple),
  Category('Jilbab', Icons.umbrella, Colors.teal),
];

List<Product> products = [
  Product('Blouse', 120000, 'Atasan'),
  Product('Kemeja', 95000, 'Atasan'),
  Product('Tunik', 130000, 'Atasan'),
  Product('Kaos', 75000, 'Atasan'),

  Product('Celana Jeans', 150000, 'Bawahan'),
  Product('Rok', 85000, 'Bawahan'),
  Product('Kulot', 95000, 'Bawahan'),
  Product('Celana Kulot', 110000, 'Bawahan'),

  Product('Pashmina', 45000, 'Jilbab'),
  Product('Segi Empat', 35000, 'Jilbab'),
  Product('Bergo', 55000, 'Jilbab'),
  Product('Khimar', 125000, 'Jilbab'),
];

// Halaman 1: Home
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Toko Fashion'),
        backgroundColor: Colors.pink,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Kategori Produk',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Expanded(
              child: ListView.builder(
                itemCount: categories.length,
                itemBuilder: (context, index) {
                  var cat = categories[index];
                  return GestureDetector(
                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) => ProductListScreen(cat),
                        ),
                      );
                    },
                    child: Container(
                      margin: EdgeInsets.only(bottom: 12),
                      padding: EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: cat.color.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(color: cat.color, width: 2),
                      ),
                      child: Row(
                        children: [
                          Icon(cat.icon, size: 40, color: cat.color),
                          SizedBox(width: 16),
                          Text(
                            cat.name,
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// Halaman 2: Daftar Produk
class ProductListScreen extends StatelessWidget {
  final Category category;
  ProductListScreen(this.category);

  @override
  Widget build(BuildContext context) {
    var filtered = products.where((p) => p.category == category.name).toList();

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        backgroundColor: category.color,
      ),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: GridView.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            childAspectRatio: 0.8,
          ),
          itemCount: filtered.length,
          itemBuilder: (context, index) {
            var product = filtered[index];
            return GestureDetector(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => ProductDetailScreen(product, category.color),
                  ),
                );
              },
              child: Container(
                padding: EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.shopping_bag, size: 50, color: category.color),
                    SizedBox(height: 12),
                    Text(
                      product.name,
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Rp ${product.price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                      style: TextStyle(
                        fontSize: 14,
                        color: category.color,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}

// Halaman 3: Detail Produk
class ProductDetailScreen extends StatelessWidget {
  final Product product;
  final Color color;
  ProductDetailScreen(this.product, this.color);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Detail Produk'),
        backgroundColor: color,
      ),
      body: Center(
        child: Padding(
          padding: EdgeInsets.all(32),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.shopping_bag, size: 100, color: color),
              SizedBox(height: 24),
              Text(
                product.name,
                style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
              ),
              SizedBox(height: 12),
              Text(
                'Rp ${product.price.toString().replaceAllMapped(RegExp(r'(\d{1,3})(?=(\d{3})+(?!\d))'), (m) => '${m[1]}.')}',
                style: TextStyle(
                  fontSize: 24,
                  color: color,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  Navigator.pop(context);
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: color,
                  padding: EdgeInsets.symmetric(horizontal: 48, vertical: 16),
                ),
                child: Text(
                  'Kembali',
                  style: TextStyle(fontSize: 16, color: Colors.white),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}