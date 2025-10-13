import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/productmodel.dart';

class CartService {
  static final CartService _instance = CartService._internal();
  factory CartService() {
    return _instance;
  }
  CartService._internal();

  final List<CartItem> _items = [];

  List<CartItem> get items => _items;

  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cartString = prefs.getString('cart_items');

    if (cartString != null && cartString.isNotEmpty) {
      List<dynamic> cartJson = jsonDecode(cartString);
      _items.clear();
      _items.addAll(cartJson.map((item) => CartItem.fromJson(item)).toList());
    }
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> cartJson = _items.map((item) => item.toJson()).toList();
    await prefs.setString('cart_items', jsonEncode(cartJson));
  }

  void addToCart(ProductModel product) {
    for (var item in _items) {
      if (item.product.name == product.name) {
        item.quantity++;
        _saveCart();
        return;
      }
    }
    _items.add(CartItem(product: product, quantity: 1));
    _saveCart();
  }
  
  // Logika harga sekarang menggunakan getter `finalPrice`
  int getTotalPrice() {
    int total = 0;
    for (var item in _items) {
      total += item.product.finalPrice * item.quantity;
    }
    return total;
  }
}