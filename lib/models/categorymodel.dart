import 'productmodel.dart';

class CategoryModel {
  String _name;
  String _description;
  String _assetImage;
  List<ProductModel> _products;

  CategoryModel({
    required String name,
    required String description,
    required String assetImage,
    required List<ProductModel> products,
  })  : _name = name,
        _description = description,
        _assetImage = assetImage,
        _products = products;

  // Getter
  String get name => _name;
  String get description => _description;
  String get assetImage => _assetImage;
  List<ProductModel> get products => _products;

  // Setter
  set name(String value) => _name = value;
  set description(String value) => _description = value;
  set assetImage(String value) => _assetImage = value;
  set products(List<ProductModel> value) => _products = value;
}

// Inheritance: PremiumCategory turunan dari CategoryModel
class PremiumCategory extends CategoryModel {
  String _badge;

  PremiumCategory({
    required String name,
    required String description,
    required String assetImage,
    required List<ProductModel> products,
    required String badge,
  })  : _badge = badge,
        super(
          name: name,
          description: description,
          assetImage: assetImage,
          products: products,
        );

  // Getter & Setter untuk badge
  String get badge => _badge;
  set badge(String value) => _badge = value;
}