import 'package:flutter/material.dart';
import 'package:flutter_application_2/models/productmodel.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'product_detail_page.dart';

class ShoeCategory {
  final String name;
  final String description;
  final String assetImage;
  final List<ProductModel> products;

  ShoeCategory({
    required this.name,
    required this.description,
    required this.assetImage,
    required this.products,
  });
}

class HomePage extends StatefulWidget {
  HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  String userEmail = '';

  @override
  void initState() {
    super.initState();
    _loadUser();
  }

  Future<void> _loadUser() async {
    final prefs = await SharedPreferences.getInstance();
    setState(() {
      userEmail = prefs.getString('user_email') ?? '';
    });
  }

  final List<ShoeCategory> categories = [
    ShoeCategory(
      name: 'Adidas',
      description: 'Sepatu olahraga dan kasual.',
      assetImage: 'assets/adidas.png',
      products: [
        ProductModel(
          name: 'Adidas Ultraboost',
          description: 'Nyaman untuk lari dan sehari-hari.',
          image: 'assets/adidas_ultraboost.png',
          price: 1800000,
        ),
        ProductModel(
          name: 'Adidas Superstar',
          description: 'Ikonik dan stylish.',
          image: 'assets/adidas_superstar.png',
          price: 1200000,
        ),
      ],
    ),
    ShoeCategory(
      name: 'Nike',
      description: 'Sepatu sport dan lifestyle.',
      assetImage: 'assets/nike.png',
      products: [
        ProductModel(
          name: 'Nike Air Max',
          description: 'Cocok untuk olahraga dan santai.',
          image: 'assets/nike_airmax.png',
          price: 2000000,
        ),
        ProductModel(
          name: 'Nike Cortez',
          description: 'Desain klasik dan nyaman.',
          image: 'assets/nike_cortez.png',
          price: 1100000,
        ),
      ],
    ),
    ShoeCategory(
      name: 'Converse',
      description: 'Sepatu klasik dan trendy.',
      assetImage: 'assets/converse.png',
      products: [
        ProductModel(
          name: 'Converse Chuck Taylor',
          description: 'Sepatu klasik sepanjang masa.',
          image: 'assets/converse_chuck.png',
          price: 800000,
        ),
        ProductModel(
          name: 'Converse One Star',
          description: 'Desain unik dan keren.',
          image: 'assets/converse_onestar.png',
          price: 900000,
        ),
      ],
    ),
    ShoeCategory(
      name: 'Salomon',
      description: 'Sepatu outdoor dan adventure.',
      assetImage: 'assets/salomon.png',
      products: [
        ProductModel(
          name: 'Salomon Speedcross',
          description: 'Sepatu trail running terbaik.',
          image: 'assets/salomon_speedcross.png',
          price: 1700000,
        ),
        ProductModel(
          name: 'Salomon X Ultra',
          description: 'Cocok untuk hiking dan outdoor.',
          image: 'assets/salomon_xultra.png',
          price: 1600000,
        ),
      ],
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('HYPEbeast'),
        backgroundColor: Colors.blue.shade700,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF8f94fb), Color(0xFF4e54c8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                width: double.infinity,
                margin: const EdgeInsets.only(bottom: 12),
                padding: const EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.85),
                  borderRadius: const BorderRadius.vertical(bottom: Radius.circular(24)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 8,
                      offset: Offset(0, 2),
                    ),
                  ],
                ),
                child: Text(
                  userEmail.isNotEmpty
                      ? 'Welcome, $userEmail'
                      : 'Welcome To HYPEbeast!',
                  style: const TextStyle(
                    fontSize: 18,
                    fontWeight: FontWeight.bold,
                    color: Color(0xFF4e54c8),
                  ),
                ),
              ),
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 8),
                child: Text(
                  'Menu Kategori',
                  style: TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                    color: Colors.blue.shade700,
                    letterSpacing: 1.2,
                  ),
                ),
              ),
              GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4), 
                childAspectRatio: 0.85, 
                children: categories.map((cat) {
                  return _buildMenuCard(context, cat);
                }).toList(),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildMenuCard(BuildContext context, ShoeCategory category) {
    return Padding(
      padding: const EdgeInsets.all(4.0), 
      child: InkWell(
        borderRadius: BorderRadius.circular(10),
        splashColor: Colors.blue.shade100,
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => CategoryDetailPage(category: category),
            ),
          );
        },
        child: AnimatedContainer(
          duration: const Duration(milliseconds: 200),
          curve: Curves.easeInOut,
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.85),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: Colors.blue.shade100.withOpacity(0.10),
                blurRadius: 3,
                offset: const Offset(0, 1),
              ),
            ],
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircleAvatar(
                radius: 26, 
                backgroundColor: Colors.blue.shade50,
                child: ClipOval(
                  child: Image.asset(
                    category.assetImage,
                    width: 40,
                    height: 40,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
              const SizedBox(height: 6),
              Text(
                category.name,
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 15, 
                  color: Colors.blue.shade700,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 2),
              Text(
                category.description,
                style: TextStyle(
                  fontSize: 11, 
                  color: Colors.grey[600],
                ),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class CategoryDetailPage extends StatelessWidget {
  final ShoeCategory category;

  const CategoryDetailPage({super.key, required this.category});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        backgroundColor: Colors.blue.shade700,
      ),
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            colors: [Color(0xFF8f94fb), Color(0xFF4e54c8)],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: category.products.length,
          itemBuilder: (context, index) {
            final ProductModel p = category.products[index];
            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8),
              elevation: 3,
              child: ListTile(
                leading: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    p.image,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
                title: Text(
                  p.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  p.description,
                  style: TextStyle(color: Colors.blue.shade700),
                ),
                trailing: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('Berhasil membeli ${p.name}')),
                    );
                  },
                  child: const Text('Beli'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.blue.shade700,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ),
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => ProductDetailPage(
                        product: p,
                      ),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}

