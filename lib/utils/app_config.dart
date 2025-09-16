class AppConfig {
  // Configuration de l'application
  static const String appName = 'MundoLibro';
  static const String appVersion = '1.0.0';
  static const String appDescription = 'Votre librairie en ligne moderne et intuitive';
  
  // Configuration des URLs d'images par défaut
  static const String defaultBookCover = 'https://via.placeholder.com/300x400?text=Livre';
  static const String defaultUserAvatar = 'https://via.placeholder.com/150?text=U';
  
  // Configuration des limites
  static const int maxCartItems = 99;
  static const int maxSearchResults = 50;
  static const int maxNotifications = 100;
  
  // Configuration des délais
  static const Duration splashDuration = Duration(seconds: 3);
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration searchDebounce = Duration(milliseconds: 500);
  
  // Configuration des prix
  static const double freeShippingThreshold = 25.0;
  static const double taxRate = 0.20; // 20% de TVA
  static const double shippingCost = 0.0; // Livraison gratuite
  
  // Configuration des notifications
  static const Duration notificationDisplayDuration = Duration(seconds: 3);
  static const int maxNotificationTitleLength = 50;
  static const int maxNotificationMessageLength = 200;
  
  // Configuration de la pagination
  static const int booksPerPage = 20;
  static const int reviewsPerPage = 10;
  static const int notificationsPerPage = 25;
  
  // Configuration des catégories par défaut
  static const List<String> defaultCategories = [
    'Fiction',
    'Science-Fiction',
    'Fantasy',
    'Mystère',
    'Philosophie',
    'Histoire',
    'Littérature',
  ];
  
  // Configuration des genres par défaut
  static const List<String> defaultGenres = [
    'Fiction',
    'Science-Fiction',
    'Fantasy',
    'Dystopie',
    'Politique',
    'Jeunesse',
    'Aventure',
    'Mystère',
    'Policier',
    'Philosophie',
    'Existentialisme',
    'Histoire',
    'Social',
    'Space Opera',
    'Futurisme',
    'Stratégie',
    'Épique',
  ];
  
  // Configuration des langues supportées
  static const List<String> supportedLanguages = [
    'Français',
    'Anglais',
    'Espagnol',
    'Allemand',
    'Italien',
  ];
  
  // Configuration des modes de paiement
  static const List<String> paymentMethods = [
    'Carte de crédit',
    'Carte de débit',
    'PayPal',
    'Virement bancaire',
    'Paiement à la livraison',
  ];
  
  // Configuration des statuts de commande
  static const List<String> orderStatuses = [
    'En attente',
    'Confirmée',
    'En cours de traitement',
    'Expédiée',
    'Livrée',
    'Annulée',
  ];
  
  // Configuration des types de notification
  static const List<String> notificationTypes = [
    'Mise à jour de commande',
    'Promotion',
    'Nouveau livre',
    'Réponse à un avis',
    'Général',
  ];
  
  // Configuration des couleurs de thème
  static const Map<String, String> themeColors = {
    'primary': '#2E7D32',
    'secondary': '#FF9800',
    'accent': '#2196F3',
    'error': '#D32F2F',
    'warning': '#FFA726',
    'success': '#4CAF50',
  };
  
  // Configuration des tailles de police
  static const Map<String, double> fontSizes = {
    'displayLarge': 32.0,
    'displayMedium': 28.0,
    'displaySmall': 24.0,
    'headlineLarge': 22.0,
    'headlineMedium': 20.0,
    'headlineSmall': 18.0,
    'titleLarge': 16.0,
    'titleMedium': 14.0,
    'titleSmall': 12.0,
    'bodyLarge': 16.0,
    'bodyMedium': 14.0,
    'bodySmall': 12.0,
  };
  
  // Configuration des espacements
  static const Map<String, double> spacing = {
    'xs': 4.0,
    'sm': 8.0,
    'md': 16.0,
    'lg': 24.0,
    'xl': 32.0,
    'xxl': 48.0,
  };
  
  // Configuration des rayons de bordure
  static const Map<String, double> borderRadius = {
    'sm': 4.0,
    'md': 8.0,
    'lg': 12.0,
    'xl': 16.0,
    'xxl': 20.0,
  };
  
  // Configuration des élévations
  static const Map<String, double> elevation = {
    'none': 0.0,
    'sm': 2.0,
    'md': 4.0,
    'lg': 8.0,
    'xl': 16.0,
  };
}
