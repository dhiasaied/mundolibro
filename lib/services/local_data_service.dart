import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/book.dart';
import '../models/user.dart';
import '../models/cart_item.dart';
import '../models/notification_model.dart';

class LocalDataService {
  static final LocalDataService _instance = LocalDataService._internal();
  factory LocalDataService() => _instance;
  LocalDataService._internal();

  List<Book> _books = [];
  List<String> _categories = [];
  List<String> _genres = [];
  User? _currentUser;
  List<CartItem> _cartItems = [];
  List<AppNotification> _notifications = [];

  // Getters
  List<Book> get books => List.from(_books);
  List<String> get categories => List.from(_categories);
  List<String> get genres => List.from(_genres);
  User? get currentUser => _currentUser;
  List<CartItem> get cartItems => List.from(_cartItems);
  List<AppNotification> get notifications => List.from(_notifications);

  // Initialisation des données
  Future<void> initializeData() async {
    await _loadBooks();
    await _loadUser();
    await _loadNotifications();
  }

  Future<void> _loadBooks() async {
    try {
      final String jsonString = await rootBundle.loadString('assets/data/books.json');
      final List<dynamic> jsonData = json.decode(jsonString);
      _books = jsonData.map((bookData) => Book.fromJson(bookData)).toList();
      _categories = _books.map((book) => book.category).toSet().toList();
      _genres = _books.expand((book) => book.genres).toSet().toList();
    } catch (e) {
      // En cas d'erreur, utiliser des données de fallback
      _books = _getFallbackBooks();
      _categories = _books.map((book) => book.category).toSet().toList();
      _genres = _books.expand((book) => book.genres).toSet().toList();
    }
  }

  Future<void> _loadUser() async {
    // Créer un utilisateur par défaut
    _currentUser = User(
      id: 'user_1',
      firstName: 'Dhia Eddine',
      lastName: 'Saied',
      email: 'Dhiasaied733@gmail.com',
      phoneNumber: '+216 92 021 578',
      address: '',
      city: 'Tunis',
      postalCode: '1000',
      country: 'Tunisie',
      favoriteGenres: ['Fiction', 'Science-Fiction'],
      favoriteAuthors: ['J.K. Rowling', 'George Orwell'],
      registrationDate: DateTime.now().subtract(const Duration(days: 30)),
    );
  }

  Future<void> _loadNotifications() async {
    // Créer quelques notifications de démonstration
    _notifications = [
      AppNotification(
        id: 'notif_1',
        title: 'Bienvenue sur MundoLibro !',
        message: 'Découvrez notre sélection de livres et profitez de nos offres spéciales.',
        type: NotificationType.welcome,
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
      ),
      AppNotification(
        id: 'notif_2',
        title: 'Nouvelle promotion disponible',
        message: 'Profitez de -20% sur tous les livres de science-fiction !',
        type: NotificationType.promotion,
        isRead: false,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
      ),
      AppNotification(
        id: 'notif_3',
        title: 'Votre commande a été expédiée',
        message: 'Votre commande #12345 a été expédiée et arrivera sous 2-3 jours ouvrés.',
        type: NotificationType.order,
        isRead: true,
        createdAt: DateTime.now().subtract(const Duration(days: 3)),
      ),
    ];
  }

  // Méthodes pour les livres
  List<Book> getAllBooks() => List.from(_books);

  List<Book> getFeaturedBooks() {
    return _books.where((book) => book.isBestseller).take(6).toList();
  }

  List<Book> getNewBooks() {
    return _books.where((book) => book.isNew).take(6).toList();
  }

  List<Book> getOnSaleBooks() {
    return _books.where((book) => book.isOnSale).take(6).toList();
  }

  List<Book> getBestsellers() {
    return _books.where((book) => book.isBestseller).toList();
  }

  List<Book> getBooksByCategory(String category) {
    return _books.where((book) => book.category == category).toList();
  }

  List<Book> getBooksByGenre(String genre) {
    return _books.where((book) => book.genres.contains(genre)).toList();
  }

  List<Book> searchBooks(String query) {
    final lowercaseQuery = query.toLowerCase();
    return _books.where((book) {
      return book.title.toLowerCase().contains(lowercaseQuery) ||
             book.author.toLowerCase().contains(lowercaseQuery) ||
             book.description.toLowerCase().contains(lowercaseQuery) ||
             book.genres.any((genre) => genre.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  Book? getBookById(String id) {
    try {
      return _books.firstWhere((book) => book.id == id);
    } catch (e) {
      return null;
    }
  }

  // Méthodes pour le panier
  void addToCart(Book book, {int quantity = 1}) {
    final existingIndex = _cartItems.indexWhere((item) => item.book.id == book.id);
    
    if (existingIndex != -1) {
      _cartItems[existingIndex] = CartItem(
        id: _cartItems[existingIndex].id,
        book: book,
        quantity: _cartItems[existingIndex].quantity + quantity,
        addedAt: _cartItems[existingIndex].addedAt,
      );
    } else {
      _cartItems.add(CartItem(
        id: 'cart_${book.id}_${DateTime.now().millisecondsSinceEpoch}',
        book: book, 
        quantity: quantity,
        addedAt: DateTime.now(),
      ));
    }
  }

  void removeFromCart(String bookId) {
    _cartItems.removeWhere((item) => item.book.id == bookId);
  }

  void updateCartQuantity(String bookId, int quantity) {
    final index = _cartItems.indexWhere((item) => item.book.id == bookId);
    if (index != -1) {
      if (quantity <= 0) {
        _cartItems.removeAt(index);
      } else {
        _cartItems[index] = CartItem(
          id: _cartItems[index].id,
          book: _cartItems[index].book,
          quantity: quantity,
          addedAt: _cartItems[index].addedAt,
        );
      }
    }
  }

  void clearCart() {
    _cartItems.clear();
  }

  bool isInCart(String bookId) {
    return _cartItems.any((item) => item.book.id == bookId);
  }

  int getCartQuantity(String bookId) {
    final item = _cartItems.firstWhere(
      (item) => item.book.id == bookId,
      orElse: () => CartItem(
        id: '',
        book: Book.fromJson({}),
        quantity: 0,
        addedAt: DateTime.now(),
      ),
    );
    return item.quantity;
  }

  double get cartTotalPrice {
    return _cartItems.fold(0.0, (sum, item) => sum + (item.book.price * item.quantity));
  }

  int get cartItemCount {
    return _cartItems.fold(0, (sum, item) => sum + item.quantity);
  }

  // Méthodes pour les notifications
  void markNotificationAsRead(String notificationId) {
    final index = _notifications.indexWhere((notif) => notif.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
    }
  }

  void markAllNotificationsAsRead() {
    _notifications = _notifications.map((notif) => notif.copyWith(isRead: true)).toList();
  }

  void deleteNotification(String notificationId) {
    _notifications.removeWhere((notif) => notif.id == notificationId);
  }

  int get unreadNotificationCount {
    return _notifications.where((notif) => !notif.isRead).length;
  }

  // Méthodes pour l'utilisateur
  void updateUserProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? address,
    String? city,
    String? postalCode,
    String? country,
  }) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        firstName: firstName ?? _currentUser!.firstName,
        lastName: lastName ?? _currentUser!.lastName,
        email: email ?? _currentUser!.email,
        phoneNumber: phoneNumber ?? _currentUser!.phoneNumber,
        address: address ?? _currentUser!.address,
        city: city ?? _currentUser!.city,
        postalCode: postalCode ?? _currentUser!.postalCode,
        country: country ?? _currentUser!.country,
      );
    }
  }

  void addFavoriteGenre(String genre) {
    if (_currentUser != null && !_currentUser!.favoriteGenres.contains(genre)) {
      _currentUser = _currentUser!.copyWith(
        favoriteGenres: [..._currentUser!.favoriteGenres, genre],
      );
    }
  }

  void removeFavoriteGenre(String genre) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        favoriteGenres: _currentUser!.favoriteGenres.where((g) => g != genre).toList(),
      );
    }
  }

  void addFavoriteAuthor(String author) {
    if (_currentUser != null && !_currentUser!.favoriteAuthors.contains(author)) {
      _currentUser = _currentUser!.copyWith(
        favoriteAuthors: [..._currentUser!.favoriteAuthors, author],
      );
    }
  }

  void removeFavoriteAuthor(String author) {
    if (_currentUser != null) {
      _currentUser = _currentUser!.copyWith(
        favoriteAuthors: _currentUser!.favoriteAuthors.where((a) => a != author).toList(),
      );
    }
  }

  // Données de fallback en cas d'erreur
  List<Book> _getFallbackBooks() {
    return [
      Book(
        id: 'fallback_1',
        title: 'Livre de démonstration',
        author: 'Auteur inconnu',
        description: 'Ceci est un livre de démonstration.',
        coverImageUrl: '',
        price: 9.99,
        category: 'Fiction',
        genres: ['Fiction'],
        rating: 4.0,
        reviewCount: 10,
        pageCount: 200,
        language: 'Français',
        publicationDate: DateTime(2023, 1, 1),
        isbn: '0000000000000',
        isNew: true,
        isBestseller: true,
        isOnSale: false,
        stock: 10,
      ),
    ];
  }
}
