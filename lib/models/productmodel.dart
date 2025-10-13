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
  // Ini akan di-override oleh class anak
  Map<String, dynamic> toJson();

  // Factory constructor untuk membuat objek dari Map (JSON)
  // Ini akan mengarahkan ke constructor .fromJson yang benar
  factory ProductModel.fromJson(Map<String, dynamic> json) {
    switch (json['category']) {
      case 'sneaker':
        return SneakerProduct.fromJson(json);
      // Tambahkan case 'watch', 'jacket', dll. di sini nanti
      default:
        throw Exception('Unknown product category: ${json['category']}');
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
          category: ProductCategory.sneaker,
          discount: discount,
        );

  // Mengubah SneakerProduct menjadi Map/JSON
  @override
  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'image': image,
        'price': price,
        'category': category.name, // Penting untuk identifikasi
        'discount': discount,
      };

  // Membuat SneakerProduct dari Map/JSON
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

//== CLASS UNTUK ITEM DI KERANJANG (PENTING!) ==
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

//== DATA LIST ==
// Hanya berisi objek dari SneakerProduct
final List<ProductModel> productList = [
  SneakerProduct(name: 'Nike Air Max', description: 'Cocok untuk olahraga dan santai.', image: 'assets/nike_airmax.png', price: 2000000, discount: 20),
  SneakerProduct(name: 'Adidas Ultraboost', description: 'Nyaman untuk lari dan sehari-hari.', image: 'assets/adidas_ultraboost.png', price: 1800000),
  SneakerProduct(name: 'Converse Chuck Taylor', description: 'Sepatu klasik sepanjang masa.', image: 'assets/converse_chuck.png', price: 800000, discount: 15),
  SneakerProduct(name: 'Salomon Speedcross', description: 'Sepatu trail running terbaik.', image: 'assets/salomon_speedcross.png', price: 1700000),
];