class Book {
  final String id;
  final String title;
  final String author;
  final String description;
  final String coverImageUrl;
  final double price;
  final double? originalPrice; // Pour les promotions
  final String category;
  final List<String> genres;
  final double rating;
  final int reviewCount;
  final int pageCount;
  final String language;
  final DateTime publicationDate;
  final String isbn;
  final bool isNew;
  final bool isBestseller;
  final bool isOnSale;
  final int stock;

  Book({
    required this.id,
    required this.title,
    required this.author,
    required this.description,
    required this.coverImageUrl,
    required this.price,
    this.originalPrice,
    required this.category,
    required this.genres,
    required this.rating,
    required this.reviewCount,
    required this.pageCount,
    required this.language,
    required this.publicationDate,
    required this.isbn,
    this.isNew = false,
    this.isBestseller = false,
    this.isOnSale = false,
    this.stock = 0,
  });

  static DateTime _parseDate(String dateString) {
    try {
      // Essayer de parser la date normalement
      return DateTime.parse(dateString);
    } catch (e) {
      // Si la date est invalide, essayer de la corriger
      if (dateString.startsWith('500-')) {
        // Corriger les dates anciennes qui commencent par 500
        final correctedDate = dateString.replaceFirst('500-', '0500-');
        try {
          return DateTime.parse(correctedDate);
        } catch (e2) {
          // Si même la correction échoue, utiliser une date par défaut
          return DateTime(500, 1, 1);
        }
      }
      // Pour toute autre erreur, utiliser une date par défaut
      return DateTime(1900, 1, 1);
    }
  }

  factory Book.fromJson(Map<String, dynamic> json) {
    return Book(
      id: json['id'] as String,
      title: json['title'] as String,
      author: json['author'] as String,
      description: json['description'] as String,
      coverImageUrl: json['coverImageUrl'] as String,
      price: (json['price'] as num).toDouble(),
      originalPrice: json['originalPrice'] != null 
          ? (json['originalPrice'] as num).toDouble() 
          : null,
      category: json['category'] as String,
      genres: List<String>.from(json['genres'] as List),
      rating: (json['rating'] as num).toDouble(),
      reviewCount: json['reviewCount'] as int,
      pageCount: json['pageCount'] as int,
      language: json['language'] as String,
      publicationDate: _parseDate(json['publicationDate'] as String),
      isbn: json['isbn'] as String,
      isNew: json['isNew'] as bool? ?? false,
      isBestseller: json['isBestseller'] as bool? ?? false,
      isOnSale: json['isOnSale'] as bool? ?? false,
      stock: json['stock'] as int? ?? 0,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'author': author,
      'description': description,
      'coverImageUrl': coverImageUrl,
      'price': price,
      'originalPrice': originalPrice,
      'category': category,
      'genres': genres,
      'rating': rating,
      'reviewCount': reviewCount,
      'pageCount': pageCount,
      'language': language,
      'publicationDate': publicationDate.toIso8601String(),
      'isbn': isbn,
      'isNew': isNew,
      'isBestseller': isBestseller,
      'isOnSale': isOnSale,
      'stock': stock,
    };
  }

  Book copyWith({
    String? id,
    String? title,
    String? author,
    String? description,
    String? coverImageUrl,
    double? price,
    double? originalPrice,
    String? category,
    List<String>? genres,
    double? rating,
    int? reviewCount,
    int? pageCount,
    String? language,
    DateTime? publicationDate,
    String? isbn,
    bool? isNew,
    bool? isBestseller,
    bool? isOnSale,
    int? stock,
  }) {
    return Book(
      id: id ?? this.id,
      title: title ?? this.title,
      author: author ?? this.author,
      description: description ?? this.description,
      coverImageUrl: coverImageUrl ?? this.coverImageUrl,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      category: category ?? this.category,
      genres: genres ?? this.genres,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      pageCount: pageCount ?? this.pageCount,
      language: language ?? this.language,
      publicationDate: publicationDate ?? this.publicationDate,
      isbn: isbn ?? this.isbn,
      isNew: isNew ?? this.isNew,
      isBestseller: isBestseller ?? this.isBestseller,
      isOnSale: isOnSale ?? this.isOnSale,
      stock: stock ?? this.stock,
    );
  }

  double get discountPercentage {
    if (originalPrice == null || originalPrice! <= price) return 0;
    return ((originalPrice! - price) / originalPrice!) * 100;
  }

  bool get isAvailable => stock > 0;
}
