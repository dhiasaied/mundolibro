import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/user.dart';

class UserService {
  static final UserService _instance = UserService._internal();
  factory UserService() => _instance;
  UserService._internal();

  User? _currentUser;
  final String _userKey = 'current_user';

  User? get currentUser => _currentUser;

  Future<void> initializeUser() async {
    final prefs = await SharedPreferences.getInstance();
    final userJson = prefs.getString(_userKey);
    
    if (userJson != null) {
      try {
        final userData = json.decode(userJson);
        _currentUser = User.fromJson(userData);
      } catch (e) {
        // Si l'utilisateur ne peut pas être chargé, créer un utilisateur par défaut
        await _createDefaultUser();
      }
    } else {
      await _createDefaultUser();
    }
  }

  Future<void> _createDefaultUser() async {
    _currentUser = User(
      id: '1',
      firstName: 'Utilisateur',
      lastName: 'Démo',
      email: 'demo@mundolibro.com',
      phoneNumber: '+33 1 23 45 67 89',
      profileImageUrl: 'https://via.placeholder.com/150',
      registrationDate: DateTime.now(),
      favoriteGenres: ['Fiction', 'Science-Fiction', 'Fantasy'],
      favoriteAuthors: ['J.K. Rowling', 'George Orwell', 'Antoine de Saint-Exupéry'],
      isEmailVerified: true,
      address: '123 Rue de la Paix',
      city: 'Paris',
      postalCode: '75001',
      country: 'France',
    );
    await saveUser();
  }

  Future<void> saveUser() async {
    if (_currentUser == null) return;
    
    final prefs = await SharedPreferences.getInstance();
    final userJson = json.encode(_currentUser!.toJson());
    await prefs.setString(_userKey, userJson);
  }

  Future<void> updateUser(User updatedUser) async {
    _currentUser = updatedUser;
    await saveUser();
  }

  Future<void> updateProfile({
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? address,
    String? city,
    String? postalCode,
    String? country,
  }) async {
    if (_currentUser == null) return;

    _currentUser = _currentUser!.copyWith(
      firstName: firstName,
      lastName: lastName,
      email: email,
      phoneNumber: phoneNumber,
      address: address,
      city: city,
      postalCode: postalCode,
      country: country,
    );
    await saveUser();
  }

  Future<void> addFavoriteGenre(String genre) async {
    if (_currentUser == null) return;

    final updatedGenres = List<String>.from(_currentUser!.favoriteGenres);
    if (!updatedGenres.contains(genre)) {
      updatedGenres.add(genre);
      _currentUser = _currentUser!.copyWith(favoriteGenres: updatedGenres);
      await saveUser();
    }
  }

  Future<void> removeFavoriteGenre(String genre) async {
    if (_currentUser == null) return;

    final updatedGenres = List<String>.from(_currentUser!.favoriteGenres);
    updatedGenres.remove(genre);
    _currentUser = _currentUser!.copyWith(favoriteGenres: updatedGenres);
    await saveUser();
  }

  Future<void> addFavoriteAuthor(String author) async {
    if (_currentUser == null) return;

    final updatedAuthors = List<String>.from(_currentUser!.favoriteAuthors);
    if (!updatedAuthors.contains(author)) {
      updatedAuthors.add(author);
      _currentUser = _currentUser!.copyWith(favoriteAuthors: updatedAuthors);
      await saveUser();
    }
  }

  Future<void> removeFavoriteAuthor(String author) async {
    if (_currentUser == null) return;

    final updatedAuthors = List<String>.from(_currentUser!.favoriteAuthors);
    updatedAuthors.remove(author);
    _currentUser = _currentUser!.copyWith(favoriteAuthors: updatedAuthors);
    await saveUser();
  }

  Future<void> logout() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_userKey);
    _currentUser = null;
  }

  bool get isLoggedIn => _currentUser != null;
}
