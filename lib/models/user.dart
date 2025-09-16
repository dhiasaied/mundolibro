class User {
  final String id;
  final String firstName;
  final String lastName;
  final String email;
  final String? phoneNumber;
  final String? profileImageUrl;
  final DateTime registrationDate;
  final List<String> favoriteGenres;
  final List<String> favoriteAuthors;
  final bool isEmailVerified;
  final String? address;
  final String? city;
  final String? postalCode;
  final String? country;

  User({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    this.phoneNumber,
    this.profileImageUrl,
    required this.registrationDate,
    this.favoriteGenres = const [],
    this.favoriteAuthors = const [],
    this.isEmailVerified = false,
    this.address,
    this.city,
    this.postalCode,
    this.country,
  });

  String get fullName => '$firstName $lastName';

  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'] as String,
      firstName: json['firstName'] as String,
      lastName: json['lastName'] as String,
      email: json['email'] as String,
      phoneNumber: json['phoneNumber'] as String?,
      profileImageUrl: json['profileImageUrl'] as String?,
      registrationDate: DateTime.parse(json['registrationDate'] as String),
      favoriteGenres: List<String>.from(json['favoriteGenres'] as List? ?? []),
      favoriteAuthors: List<String>.from(json['favoriteAuthors'] as List? ?? []),
      isEmailVerified: json['isEmailVerified'] as bool? ?? false,
      address: json['address'] as String?,
      city: json['city'] as String?,
      postalCode: json['postalCode'] as String?,
      country: json['country'] as String?,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'firstName': firstName,
      'lastName': lastName,
      'email': email,
      'phoneNumber': phoneNumber,
      'profileImageUrl': profileImageUrl,
      'registrationDate': registrationDate.toIso8601String(),
      'favoriteGenres': favoriteGenres,
      'favoriteAuthors': favoriteAuthors,
      'isEmailVerified': isEmailVerified,
      'address': address,
      'city': city,
      'postalCode': postalCode,
      'country': country,
    };
  }

  User copyWith({
    String? id,
    String? firstName,
    String? lastName,
    String? email,
    String? phoneNumber,
    String? profileImageUrl,
    DateTime? registrationDate,
    List<String>? favoriteGenres,
    List<String>? favoriteAuthors,
    bool? isEmailVerified,
    String? address,
    String? city,
    String? postalCode,
    String? country,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      email: email ?? this.email,
      phoneNumber: phoneNumber ?? this.phoneNumber,
      profileImageUrl: profileImageUrl ?? this.profileImageUrl,
      registrationDate: registrationDate ?? this.registrationDate,
      favoriteGenres: favoriteGenres ?? this.favoriteGenres,
      favoriteAuthors: favoriteAuthors ?? this.favoriteAuthors,
      isEmailVerified: isEmailVerified ?? this.isEmailVerified,
      address: address ?? this.address,
      city: city ?? this.city,
      postalCode: postalCode ?? this.postalCode,
      country: country ?? this.country,
    );
  }
}
