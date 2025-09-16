import 'package:flutter/material.dart';
import '../services/local_data_service.dart';
import '../services/book_service.dart';
import '../services/user_service.dart';
import '../services/notification_service.dart';
import '../models/user.dart';
import '../models/cart_item.dart';
import '../models/notification_model.dart';

class AppProvider with ChangeNotifier {
  final LocalDataService _localDataService = LocalDataService();
  final BookService _bookService = BookService();
  final UserService _userService = UserService();
  final NotificationService _notificationService = NotificationService();

  // État de l'application
  bool _isLoading = false;
  String _error = '';
  bool _isDarkMode = false;

  // Getters
  bool get isLoading => _isLoading;
  String get error => _error;
  bool get isDarkMode => _isDarkMode;
  User? get currentUser => _localDataService.currentUser;
  List<CartItem> get cartItems => _localDataService.cartItems;
  int get cartItemCount => _localDataService.cartItemCount;
  double get cartTotalPrice => _localDataService.cartTotalPrice;
  List<AppNotification> get notifications => _localDataService.notifications;
  int get unreadNotificationCount => _localDataService.unreadNotificationCount;

  // Initialisation
  Future<void> initializeApp() async {
    _setLoading(true);
    try {
      await _localDataService.initializeData();
      _clearError();
    } catch (e) {
      _setError('Erreur lors de l\'initialisation: $e');
    } finally {
      _setLoading(false);
    }
  }

  // Gestion des erreurs
  void _setError(String error) {
    _error = error;
    notifyListeners();
  }

  void _clearError() {
    _error = '';
    notifyListeners();
  }

  void _setLoading(bool loading) {
    _isLoading = loading;
    notifyListeners();
  }

  // Gestion du thème
  void toggleTheme() {
    _isDarkMode = !_isDarkMode;
    notifyListeners();
  }

  // Gestion du panier
  Future<void> addToCart(String bookId, {int quantity = 1}) async {
    try {
      final book = _localDataService.getBookById(bookId);
      if (book != null) {
        _localDataService.addToCart(book, quantity: quantity);
        notifyListeners();
      }
    } catch (e) {
      _setError('Erreur lors de l\'ajout au panier: $e');
    }
  }

  Future<void> removeFromCart(String bookId) async {
    try {
      _localDataService.removeFromCart(bookId);
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la suppression du panier: $e');
    }
  }

  Future<void> updateCartQuantity(String bookId, int quantity) async {
    try {
      _localDataService.updateCartQuantity(bookId, quantity);
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la mise à jour du panier: $e');
    }
  }

  Future<void> clearCart() async {
    try {
      _localDataService.clearCart();
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la vidange du panier: $e');
    }
  }

  bool isInCart(String bookId) {
    return _localDataService.isInCart(bookId);
  }

  int getCartQuantity(String bookId) {
    return _localDataService.getCartQuantity(bookId);
  }

  // Gestion des notifications
  Future<void> markNotificationAsRead(String notificationId) async {
    try {
      _localDataService.markNotificationAsRead(notificationId);
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la mise à jour de la notification: $e');
    }
  }

  Future<void> markAllNotificationsAsRead() async {
    try {
      _localDataService.markAllNotificationsAsRead();
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la mise à jour des notifications: $e');
    }
  }

  Future<void> deleteNotification(String notificationId) async {
    try {
      _localDataService.deleteNotification(notificationId);
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la suppression de la notification: $e');
    }
  }

  // Gestion du profil utilisateur
  Future<void> updateUserProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? address,
    String? city,
    String? postalCode,
    String? country,
  }) async {
    try {
      _localDataService.updateUserProfile(
        firstName: firstName,
        lastName: lastName,
        email: email,
        phoneNumber: phoneNumber,
        address: address,
        city: city,
        postalCode: postalCode,
        country: country,
      );
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la mise à jour du profil: $e');
    }
  }

  Future<void> addFavoriteGenre(String genre) async {
    try {
      _localDataService.addFavoriteGenre(genre);
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de l\'ajout du genre favori: $e');
    }
  }

  Future<void> removeFavoriteGenre(String genre) async {
    try {
      _localDataService.removeFavoriteGenre(genre);
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la suppression du genre favori: $e');
    }
  }

  Future<void> addFavoriteAuthor(String author) async {
    try {
      _localDataService.addFavoriteAuthor(author);
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de l\'ajout de l\'auteur favori: $e');
    }
  }

  Future<void> removeFavoriteAuthor(String author) async {
    try {
      _localDataService.removeFavoriteAuthor(author);
      notifyListeners();
    } catch (e) {
      _setError('Erreur lors de la suppression de l\'auteur favori: $e');
    }
  }

  // Services getters pour les écrans
  LocalDataService get localDataService => _localDataService;
  BookService get bookService => _bookService;
  UserService get userService => _userService;
  NotificationService get notificationService => _notificationService;
}
