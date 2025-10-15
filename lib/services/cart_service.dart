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

  // Fungsi untuk menyimpan perubahan ke memori HP
  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    List<Map<String, dynamic>> cartJson = _items.map((item) => item.toJson()).toList();
    await prefs.setString('cart_items', jsonEncode(cartJson));
  }

  // Fungsi untuk memuat data keranjang saat aplikasi dibuka
  Future<void> loadCart() async {
    final prefs = await SharedPreferences.getInstance();
    final String? cartString = prefs.getString('cart_items');

    if (cartString != null && cartString.isNotEmpty) {
      List<dynamic> cartJson = jsonDecode(cartString);
      _items.clear();
      _items.addAll(cartJson.map((item) => CartItem.fromJson(item)).toList());
    }
  }

  // Fungsi utama untuk menambah produk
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

  // -- FUNGSI BARU UNTUK INTERAKSI --

  // Fungsi untuk menambah kuantitas
  void incrementQuantity(CartItem item) {
    item.quantity++;
    _saveCart();
  }

  // Fungsi untuk mengurangi kuantitas
  void decrementQuantity(CartItem item) {
    if (item.quantity > 1) {
      item.quantity--;
    } else {
      // Jika kuantitas sisa 1, hapus item dari keranjang
      removeFromCart(item);
    }
    _saveCart();
  }

  // Fungsi untuk menghapus satu item dari keranjang
  void removeFromCart(CartItem item) {
    _items.remove(item);
    _saveCart();
  }
  
  // Fungsi untuk mengosongkan seluruh keranjang
  void clearCart() {
    _items.clear();
    _saveCart();
  }

  // Fungsi untuk menghitung total harga
  int getTotalPrice() {
    return _items.fold(0, (total, item) => total + (item.product.finalPrice * item.quantity));
  }
}