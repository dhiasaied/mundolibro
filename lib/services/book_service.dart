import 'dart:convert';
import 'dart:math';
import 'package:flutter/services.dart';
import '../models/book.dart';

class BookService {
  static final BookService _instance = BookService._internal();
  factory BookService() => _instance;
  BookService._internal();

  List<Book> _books = [];
  List<String> _categories = [];
  List<String> _genres = [];

  // Données simulées de livres
  final List<Map<String, dynamic>> _sampleBooks = [
    {
      'id': '1',
      'title': 'Le Petit Prince',
      'author': 'Antoine de Saint-Exupéry',
      'description': 'Un conte poétique et philosophique qui raconte l\'histoire d\'un petit prince qui voyage de planète en planète.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/51yM%2B8liE5L._SX342_SY445_.jpg',
      'price': 8.90,
      'originalPrice': 12.90,
      'category': 'Littérature',
      'genres': ['Fiction', 'Philosophie', 'Jeunesse'],
      'rating': 4.8,
      'reviewCount': 1250,
      'pageCount': 96,
      'language': 'Français',
      'publicationDate': '1943-04-06',
      'isbn': '9782070408504',
      'isNew': false,
      'isBestseller': true,
      'isOnSale': true,
      'stock': 50,
    },
    {
      'id': '2',
      'title': '1984',
      'author': 'George Orwell',
      'description': 'Un roman dystopique qui décrit une société totalitaire où la surveillance est omniprésente.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/71kxa1-0mfL.jpg',
      'price': 14.50,
      'category': 'Science-Fiction',
      'genres': ['Dystopie', 'Politique', 'Fiction'],
      'rating': 4.6,
      'reviewCount': 890,
      'pageCount': 328,
      'language': 'Français',
      'publicationDate': '1949-06-08',
      'isbn': '9782070368228',
      'isNew': false,
      'isBestseller': true,
      'isOnSale': false,
      'stock': 30,
    },
    {
      'id': '3',
      'title': 'Harry Potter et la Pierre Philosophale',
      'author': 'J.K. Rowling',
      'description': 'Le premier tome de la saga Harry Potter qui raconte les aventures d\'un jeune sorcier.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/81YOuOGFCJL.jpg',
      'price': 19.90,
      'category': 'Fantasy',
      'genres': ['Fantasy', 'Jeunesse', 'Aventure'],
      'rating': 4.9,
      'reviewCount': 2100,
      'pageCount': 320,
      'language': 'Français',
      'publicationDate': '1997-06-26',
      'isbn': '9782070612365',
      'isNew': false,
      'isBestseller': true,
      'isOnSale': false,
      'stock': 75,
    },
    {
      'id': '4',
      'title': 'L\'Étranger',
      'author': 'Albert Camus',
      'description': 'Un roman existentialiste qui raconte l\'histoire de Meursault, un homme indifférent à tout.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/51yM%2B8liE5L._SX342_SY445_.jpg',
      'price': 7.50,
      'category': 'Littérature',
      'genres': ['Philosophie', 'Fiction', 'Existentialisme'],
      'rating': 4.4,
      'reviewCount': 650,
      'pageCount': 123,
      'language': 'Français',
      'publicationDate': '1942-05-19',
      'isbn': '9782070360024',
      'isNew': false,
      'isBestseller': false,
      'isOnSale': false,
      'stock': 25,
    },
    {
      'id': '5',
      'title': 'Dune',
      'author': 'Frank Herbert',
      'description': 'Une épopée spatiale complexe se déroulant sur la planète désertique d\'Arrakis.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/81zN2U2Y3FL.jpg',
      'price': 22.90,
      'originalPrice': 28.90,
      'category': 'Science-Fiction',
      'genres': ['Science-Fiction', 'Space Opera', 'Politique'],
      'rating': 4.7,
      'reviewCount': 1100,
      'pageCount': 688,
      'language': 'Français',
      'publicationDate': '1965-08-01',
      'isbn': '9782070368228',
      'isNew': false,
      'isBestseller': false,
      'isOnSale': true,
      'stock': 40,
    },
    {
      'id': '6',
      'title': 'Le Seigneur des Anneaux',
      'author': 'J.R.R. Tolkien',
      'description': 'Une trilogie épique de fantasy qui raconte la quête pour détruire l\'Anneau Unique.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/71jLBXtWJWL.jpg',
      'price': 25.90,
      'category': 'Fantasy',
      'genres': ['Fantasy', 'Épique', 'Aventure'],
      'rating': 4.9,
      'reviewCount': 1800,
      'pageCount': 1216,
      'language': 'Français',
      'publicationDate': '1954-07-29',
      'isbn': '9782070612365',
      'isNew': false,
      'isBestseller': true,
      'isOnSale': false,
      'stock': 60,
    },
    {
      'id': '7',
      'title': 'L\'Art de la guerre',
      'author': 'Sun Tzu',
      'description': 'Un traité militaire chinois ancien sur la stratégie et la tactique.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/51yM%2B8liE5L._SX342_SY445_.jpg',
      'price': 12.90,
      'category': 'Philosophie',
      'genres': ['Stratégie', 'Philosophie', 'Histoire'],
      'rating': 4.5,
      'reviewCount': 420,
      'pageCount': 256,
      'language': 'Français',
      'publicationDate': '0500-01-01',
      'isbn': '9782070360024',
      'isNew': false,
      'isBestseller': false,
      'isOnSale': false,
      'stock': 35,
    },
    {
      'id': '8',
      'title': 'Fondation',
      'author': 'Isaac Asimov',
      'description': 'Une série de science-fiction qui raconte l\'histoire de la Fondation psychohistorique.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/81zN2U2Y3FL.jpg',
      'price': 18.50,
      'category': 'Science-Fiction',
      'genres': ['Science-Fiction', 'Politique', 'Futurisme'],
      'rating': 4.6,
      'reviewCount': 780,
      'pageCount': 244,
      'language': 'Français',
      'publicationDate': '1951-05-01',
      'isbn': '9782070368228',
      'isNew': false,
      'isBestseller': false,
      'isOnSale': false,
      'stock': 20,
    },
    {
      'id': '9',
      'title': 'Les Misérables',
      'author': 'Victor Hugo',
      'description': 'Un roman historique français qui raconte l\'histoire de Jean Valjean et de la société française du XIXe siècle.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/71jLBXtWJWL.jpg',
      'price': 16.90,
      'originalPrice': 22.90,
      'category': 'Littérature',
      'genres': ['Histoire', 'Fiction', 'Social'],
      'rating': 4.7,
      'reviewCount': 950,
      'pageCount': 1463,
      'language': 'Français',
      'publicationDate': '1862-01-01',
      'isbn': '9782070612365',
      'isNew': false,
      'isBestseller': false,
      'isOnSale': true,
      'stock': 45,
    },
    {
      'id': '10',
      'title': 'Le Nom de la Rose',
      'author': 'Umberto Eco',
      'description': 'Un roman policier historique qui se déroule dans une abbaye bénédictine au XIVe siècle.',
      'coverImageUrl': 'https://images-na.ssl-images-amazon.com/images/I/51yM%2B8liE5L._SX342_SY445_.jpg',
      'price': 21.90,
      'category': 'Mystère',
      'genres': ['Mystère', 'Histoire', 'Policier'],
      'rating': 4.5,
      'reviewCount': 680,
      'pageCount': 512,
      'language': 'Français',
      'publicationDate': '1980-01-01',
      'isbn': '9782070360024',
      'isNew': true,
      'isBestseller': false,
      'isOnSale': false,
      'stock': 30,
    },
  ];

  Future<void> initializeData() async {
    try {
      // Charger les données depuis le fichier JSON
      final String jsonString = await rootBundle.loadString('assets/data/books.json');
      final List<dynamic> jsonData = json.decode(jsonString);
      _books = jsonData.map((bookData) => Book.fromJson(bookData)).toList();
    } catch (e) {
      // En cas d'erreur, utiliser les données de fallback
      _books = _sampleBooks.map((bookData) => Book.fromJson(bookData)).toList();
    }
    _categories = _books.map((book) => book.category).toSet().toList();
    _genres = _books.expand((book) => book.genres).toSet().toList();
  }

  List<Book> getAllBooks() {
    if (_books.isEmpty) {
      // Ensure initialization happens synchronously for first access
      // Caller should await initializeApp at startup, but we guard here.
      initializeData();
    }
    return List.from(_books);
  }

  List<Book> getFeaturedBooks() {
    if (_books.isEmpty) initializeData();
    return _books.where((book) => book.isBestseller).take(6).toList();
  }

  List<Book> getNewBooks() {
    if (_books.isEmpty) initializeData();
    return _books.where((book) => book.isNew).take(6).toList();
  }

  List<Book> getOnSaleBooks() {
    if (_books.isEmpty) initializeData();
    return _books.where((book) => book.isOnSale).take(6).toList();
  }

  List<Book> getBooksByCategory(String category) {
    if (_books.isEmpty) initializeData();
    return _books.where((book) => book.category == category).toList();
  }

  List<Book> getBooksByGenre(String genre) {
    if (_books.isEmpty) initializeData();
    return _books.where((book) => book.genres.contains(genre)).toList();
  }

  List<Book> searchBooks(String query) {
    if (_books.isEmpty) initializeData();
    final lowercaseQuery = query.toLowerCase();
    return _books.where((book) {
      return book.title.toLowerCase().contains(lowercaseQuery) ||
             book.author.toLowerCase().contains(lowercaseQuery) ||
             book.description.toLowerCase().contains(lowercaseQuery) ||
             book.genres.any((genre) => genre.toLowerCase().contains(lowercaseQuery));
    }).toList();
  }

  List<Book> getBooksByPriceRange(double minPrice, double maxPrice) {
    if (_books.isEmpty) initializeData();
    return _books.where((book) => 
      book.price >= minPrice && book.price <= maxPrice).toList();
  }

  List<Book> getBooksByRating(double minRating) {
    if (_books.isEmpty) initializeData();
    return _books.where((book) => book.rating >= minRating).toList();
  }

  Book? getBookById(String id) {
    if (_books.isEmpty) initializeData();
    try {
      return _books.firstWhere((book) => book.id == id);
    } catch (e) {
      return null;
    }
  }

  List<String> getCategories() {
    if (_categories.isEmpty) initializeData();
    return List.from(_categories);
  }

  List<String> getGenres() {
    if (_genres.isEmpty) initializeData();
    return List.from(_genres);
  }

  List<Book> getRecommendedBooks(String userId) {
    // Simulation de recommandations basées sur l'historique
    if (_books.isEmpty) initializeData();
    final random = Random();
    return _books..shuffle(random);
  }

  List<Book> getBestsellers() {
    if (_books.isEmpty) initializeData();
    return _books.where((book) => book.isBestseller).toList();
  }

  List<Book> getRecentlyAdded() {
    if (_books.isEmpty) initializeData();
    final sortedBooks = List<Book>.from(_books);
    sortedBooks.sort((a, b) => b.publicationDate.compareTo(a.publicationDate));
    return sortedBooks.take(10).toList();
  }
}
