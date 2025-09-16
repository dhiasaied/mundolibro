import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/cart_item.dart';
import '../models/book.dart';

class CartService {
  static final CartService _instance = CartService._internal();
  factory CartService() => _instance;
  CartService._internal();

  List<CartItem> _cartItems = [];
  final String _cartKey = 'cart_items';

  List<CartItem> get cartItems => List.from(_cartItems);

  int get itemCount => _cartItems.fold(0, (sum, item) => sum + item.quantity);

  double get totalPrice => _cartItems.fold(0.0, (sum, item) => sum + item.totalPrice);

  Future<void> initializeCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = prefs.getString(_cartKey);
    
    if (cartJson != null) {
      try {
        final List<dynamic> cartData = json.decode(cartJson);
        _cartItems = cartData
            .map((item) => CartItem.fromJson(item as Map<String, dynamic>))
            .toList();
      } catch (e) {
        _cartItems = [];
      }
    }
  }

  Future<void> _saveCart() async {
    final prefs = await SharedPreferences.getInstance();
    final cartJson = json.encode(_cartItems.map((item) => item.toJson()).toList());
    await prefs.setString(_cartKey, cartJson);
  }

  Future<void> addToCart(Book book, {int quantity = 1}) async {
    final existingItemIndex = _cartItems.indexWhere((item) => item.book.id == book.id);
    
    if (existingItemIndex != -1) {
      // Mettre à jour la quantité si l'article existe déjà
      final existingItem = _cartItems[existingItemIndex];
      _cartItems[existingItemIndex] = existingItem.copyWith(
        quantity: existingItem.quantity + quantity,
      );
    } else {
      // Ajouter un nouvel article au panier
      final newItem = CartItem(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        book: book,
        quantity: quantity,
        addedAt: DateTime.now(),
      );
      _cartItems.add(newItem);
    }
    
    await _saveCart();
  }

  Future<void> removeFromCart(String bookId) async {
    _cartItems.removeWhere((item) => item.book.id == bookId);
    await _saveCart();
  }

  Future<void> updateQuantity(String bookId, int quantity) async {
    if (quantity <= 0) {
      await removeFromCart(bookId);
      return;
    }

    final itemIndex = _cartItems.indexWhere((item) => item.book.id == bookId);
    if (itemIndex != -1) {
      _cartItems[itemIndex] = _cartItems[itemIndex].copyWith(quantity: quantity);
      await _saveCart();
    }
  }

  Future<void> clearCart() async {
    _cartItems.clear();
    await _saveCart();
  }

  bool isInCart(String bookId) {
    return _cartItems.any((item) => item.book.id == bookId);
  }

  int getQuantity(String bookId) {
    final item = _cartItems.firstWhere(
      (item) => item.book.id == bookId,
      orElse: () => CartItem(
        id: '',
        book: Book(
          id: '',
          title: '',
          author: '',
          description: '',
          coverImageUrl: '',
          price: 0,
          category: '',
          genres: [],
          rating: 0,
          reviewCount: 0,
          pageCount: 0,
          language: '',
          publicationDate: DateTime.now(),
          isbn: '',
        ),
        quantity: 0,
        addedAt: DateTime.now(),
      ),
    );
    return item.quantity;
  }

  CartItem? getCartItem(String bookId) {
    try {
      return _cartItems.firstWhere((item) => item.book.id == bookId);
    } catch (e) {
      return null;
    }
  }
}
