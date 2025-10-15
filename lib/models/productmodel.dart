// Enum untuk kategori
enum ProductCategory {
  sneaker,
  watch,
  jacket,
}

//== BASE CLASS (PARENT) - ABSTRACT ==
abstract class ProductModel {
  final String name;
  final String description;
  final String image;
  final int price;
  final ProductCategory category;
  final int? discount;

  ProductModel({
    required this.name,
    required this.description,
    required this.image,
    required this.price,
    required this.category,
    this.discount,
  });

  bool get isDiscounted => discount != null && discount! > 0;
  int get finalPrice {
    if (isDiscounted) {
      return price - (price * discount! ~/ 100);
    }
    return price;
  }

  // Method untuk mengubah objek menjadi Map (JSON)
  Map<String, dynamic> toJson();

  // Factory constructor untuk membuat objek dari Map (JSON)
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    // Mengambil nama kategori dari JSON
    final categoryString = json['category'];
    // Mencocokkan string dengan nilai enum
    switch (categoryString) {
      case 'sneaker':
        return SneakerProduct.fromJson(json);
      case 'watch': // Tambahan untuk Watch
        return WatchProduct.fromJson(json);
      case 'jacket': // Tambahan untuk Jacket
        return JacketProduct.fromJson(json);
      default:
        throw Exception('Unknown product category: $categoryString');
    }
  }
}

//== SUBCLASS (CHILD) - SNEAKERPRODUCT ==
class SneakerProduct extends ProductModel {
  SneakerProduct({
    required String name,
    required String description,
    required String image,
    required int price,
    int? discount,
  }) : super(
          name: name,
          description: description,
          image: image,
          price: price,
          category: ProductCategory.sneaker, // Kategori spesifik
          discount: discount,
        );

  @override
  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'image': image,
        'price': price,
        'category': category.name, // 'sneaker'
        'discount': discount,
      };

  factory SneakerProduct.fromJson(Map<String, dynamic> json) {
    return SneakerProduct(
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: json['price'],
      discount: json['discount'],
    );
  }
}

//== SUBCLASS (CHILD) - WATCHPRODUCT (BARU) ==
class WatchProduct extends ProductModel {
  WatchProduct({
    required String name,
    required String description,
    required String image,
    required int price,
    int? discount,
  }) : super(
          name: name,
          description: description,
          image: image,
          price: price,
          category: ProductCategory.watch, // Kategori spesifik
          discount: discount,
        );

  @override
  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'image': image,
        'price': price,
        'category': category.name, // 'watch'
        'discount': discount,
      };

  factory WatchProduct.fromJson(Map<String, dynamic> json) {
    return WatchProduct(
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: json['price'],
      discount: json['discount'],
    );
  }
}

//== SUBCLASS (CHILD) - JACKETPRODUCT (BARU) ==
class JacketProduct extends ProductModel {
  JacketProduct({
    required String name,
    required String description,
    required String image,
    required int price,
    int? discount,
  }) : super(
          name: name,
          description: description,
          image: image,
          price: price,
          category: ProductCategory.jacket, // Kategori spesifik
          discount: discount,
        );

  @override
  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'image': image,
        'price': price,
        'category': category.name, // 'jacket'
        'discount': discount,
      };

  factory JacketProduct.fromJson(Map<String, dynamic> json) {
    return JacketProduct(
      name: json['name'],
      description: json['description'],
      image: json['image'],
      price: json['price'],
      discount: json['discount'],
    );
  }
}


//== CLASS UNTUK ITEM DI KERANJANG ==
class CartItem {
  final ProductModel product;
  int quantity;

  CartItem({required this.product, required this.quantity});

  Map<String, dynamic> toJson() => {
        'product': product.toJson(),
        'quantity': quantity,
      };

  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      product: ProductModel.fromJson(json['product']),
      quantity: json['quantity'],
    );
  }
}


//== DATA LIST (SUDAH DIPERBARUI) ==
final List<ProductModel> productList = [
  // Sneakers
  SneakerProduct(name: 'Nike Air Max', description: 'Cocok untuk olahraga dan santai.', image: 'assets/nike_airmax.png', price: 2000000, discount: 20),
  SneakerProduct(name: 'Adidas Ultraboost', description: 'Nyaman untuk lari dan sehari-hari.', image: 'assets/adidas_ultraboost.png', price: 1800000),
  SneakerProduct(name: 'Adidas SuperStars', description: 'Dipake Kece Banget Sumpah.', image: 'assets/adidas_superstar.png', price: 2000000),
  SneakerProduct(name: 'Nike Cortez', description: 'Classic.', image: 'assets/nike_cortez.png', price: 1600000),
  SneakerProduct(name: 'Salomon X Ultra', description: 'Hiking.', image: 'assets/salomon_xultra.png', price: 3500000),
  
  // Watches (Data Baru)
  WatchProduct(name: 'Casio G-Shock', description: 'Tahan banting dan stylish.', image: 'assets/casio_gshock.jpg', price: 2500000, discount: 10),
  WatchProduct(name: 'Garmin Fenix 7', description: 'Smartwatch untuk petualang sejati.', image: 'assets/garmin_fenix.jpg', price: 11000000),
  WatchProduct(name: 'Oakley TORPED Orange', description: 'vintage.', image: 'assets/OakleyTORPEDOrange.jpg', price: 28600000),
  WatchProduct(name: 'Cartier Paris Santos Dumont Wrist Watchrirca 1980s', description: 'vintage.', image: 'assets/CartierParisSantosDumontWristWatchrirca1980s.jpg', price: 102500000),

  // Jackets (Data Baru)
  JacketProduct(name: 'TNF Windbreaker', description: 'Jaket ringan anti angin.', image: 'assets/tnf_jacket.jpg', price: 950000),
  JacketProduct(name: 'Patagonia Fleece', description: 'Hangat dan ramah lingkungan.', image: 'assets/patagonia_fleece.jpg', price: 1500000, discount: 25),
  JacketProduct(name: 'Arcteryx Kappa', description: 'Hiking', image: 'assets/Arcteryx.jpg', price: 7000000, discount: 25),
  JacketProduct(name: 'Bape ABC Camo Shark', description: 'Outfit', image: 'assets/BapeABC CamoShark.jpg', price: 9600000, discount: 25),

  // Sneakers (Lanjutan)
  SneakerProduct(name: 'Converse Chuck Taylor', description: 'Sepatu klasik sepanjang masa.', image: 'assets/converse_chuck.png', price: 800000, discount: 15),
  SneakerProduct(name: 'Salomon Speedcross', description: 'Sepatu trail running terbaik.', image: 'assets/salomon_speedcross.png', price: 1700000),
];