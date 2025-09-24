class ProductModel {
  final String name;
  final String description;
  final String image;
  final int price;

  ProductModel({
    required this.name,
    required this.description,
    required this.image,
    required this.price,
  });
}

// Inheritance: subclass dari ProductModel
class DiscountProduct extends ProductModel {
  int _discount; // persen

  DiscountProduct(
    String name,
    String description,
    String image,
    int price,
    this._discount,
  ) : super(
          name: name,
          description: description,
          image: image,
          price: price,
        );

  // Getter & Setter untuk discount
  int get discount => _discount;
  set discount(int value) => _discount = value;

  // Polymorphism: override method info
  String info() {
    final discountedPrice = price - (price * discount ~/ 100);
    return '$name (Diskon $discount%) - Rp $discountedPrice';
  }
}