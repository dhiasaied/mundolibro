# Guide de Développement - MundoLibro

## 🏗️ Architecture de l'Application

### Structure des Dossiers
```
lib/
├── models/              # Modèles de données
│   ├── book.dart
│   ├── user.dart
│   ├── cart_item.dart
│   ├── order.dart
│   ├── review.dart
│   └── notification_model.dart
├── services/            # Services de données
│   ├── book_service.dart
│   ├── user_service.dart
│   ├── cart_service.dart
│   └── notification_service.dart
├── providers/           # Gestion d'état
│   └── app_provider.dart
├── screens/             # Écrans de l'application
│   ├── splash_screen.dart
│   ├── main_navigation.dart
│   ├── home_screen.dart
│   ├── catalog_screen.dart
│   ├── book_detail_screen.dart
│   ├── cart_screen.dart
│   ├── checkout_screen.dart
│   ├── order_confirmation_screen.dart
│   ├── profile_screen.dart
│   ├── notifications_screen.dart
│   └── search_screen.dart
├── widgets/             # Widgets réutilisables
│   ├── book_card.dart
│   ├── section_header.dart
│   ├── search_bar_widget.dart
│   ├── rating_widget.dart
│   ├── review_card.dart
│   ├── cart_item_card.dart
│   ├── profile_option_card.dart
│   ├── notification_card.dart
│   └── filter_bottom_sheet.dart
├── utils/               # Utilitaires
│   ├── app_theme.dart
│   └── app_config.dart
└── main.dart           # Point d'entrée
```

## 🎯 Principes de Développement

### 1. Séparation des Responsabilités
- **Models** : Définition des structures de données
- **Services** : Logique métier et accès aux données
- **Providers** : Gestion d'état globale
- **Screens** : Interface utilisateur et logique de présentation
- **Widgets** : Composants réutilisables

### 2. Gestion d'État
L'application utilise **Provider** pour la gestion d'état :
- `AppProvider` : État global de l'application
- Services individuels pour chaque domaine métier
- Persistance locale avec `SharedPreferences`

### 3. Thème et Design
- Charte graphique unifiée dans `app_theme.dart`
- Configuration centralisée dans `app_config.dart`
- Support du mode sombre/clair
- Animations fluides avec `flutter_staggered_animations`

## 🔧 Services et Données

### BookService
- Gestion des livres et catalogue
- Données simulées intégrées
- Méthodes de recherche et filtrage
- Catégorisation et genres

### UserService
- Gestion du profil utilisateur
- Préférences et favoris
- Persistance locale des données

### CartService
- Gestion du panier d'achat
- Calcul des totaux
- Persistance des articles

### NotificationService
- Notifications locales
- Types de notifications variés
- Gestion des états lu/non lu

## 📱 Écrans Principaux

### SplashScreen
- Animation de démarrage
- Initialisation de l'application
- Transition vers l'écran principal

### HomeScreen
- Carrousel de livres en vedette
- Sections thématiques
- Barre de recherche
- Navigation vers les catégories

### CatalogScreen
- Liste des livres avec filtres
- Système de tri
- Pagination
- Recherche avancée

### BookDetailScreen
- Informations détaillées du livre
- Avis et commentaires
- Ajout au panier
- Onglets pour description/avis/détails

### CartScreen
- Gestion des articles
- Modification des quantités
- Calcul des totaux
- Passage à la commande

### CheckoutScreen
- Formulaire de livraison
- Sélection du mode de paiement
- Récapitulatif de commande
- Validation et confirmation

## 🎨 Widgets Réutilisables

### BookCard
- Affichage compact d'un livre
- Badges (nouveau, bestseller, promotion)
- Actions (ajouter au panier, favoris)
- Responsive et animé

### SectionHeader
- En-têtes de sections
- Bouton "Voir tout"
- Style cohérent

### SearchBarWidget
- Barre de recherche réutilisable
- Mode lecture seule ou interactif
- Callbacks personnalisables

### RatingWidget
- Affichage des notes étoiles
- Tailles configurables
- Affichage numérique optionnel

## 🚀 Fonctionnalités Avancées

### Animations
- `flutter_staggered_animations` pour les listes
- Transitions fluides entre écrans
- Animations de chargement
- Micro-interactions

### Gestion des Images
- `cached_network_image` pour le cache
- Images de fallback
- Chargement asynchrone
- Optimisation des performances

### Recherche
- Recherche en temps réel
- Suggestions de recherche
- Filtres avancés
- Historique des recherches

### Notifications
- Système de notifications local
- Types variés (commandes, promotions, etc.)
- Gestion des états
- Actions contextuelles

## 🔄 Flux de Données

### Initialisation
1. `SplashScreen` se charge
2. `AppProvider.initializeApp()` est appelé
3. Tous les services sont initialisés
4. Navigation vers `MainNavigation`

### Navigation
1. `MainNavigation` avec `BottomNavigationBar`
2. Écrans principaux dans `IndexedStack`
3. Navigation par pile pour les détails
4. Transitions fluides

### Gestion d'État
1. Actions utilisateur dans les écrans
2. Appels aux services via `AppProvider`
3. Mise à jour de l'état
4. Rebuild des widgets concernés

## 🧪 Tests

### Structure des Tests
```
test/
├── app_test.dart           # Tests de l'application
├── models/                 # Tests des modèles
├── services/               # Tests des services
├── widgets/                # Tests des widgets
└── screens/                # Tests des écrans
```

### Commandes de Test
```bash
# Lancer tous les tests
flutter test

# Lancer un test spécifique
flutter test test/app_test.dart

# Tests avec couverture
flutter test --coverage
```

## 📦 Dépendances

### Principales
- `provider: ^6.1.2` - Gestion d'état
- `shared_preferences: ^2.2.3` - Stockage local
- `flutter_staggered_animations: ^1.1.1` - Animations
- `carousel_slider: ^5.0.0` - Carrousel
- `cached_network_image: ^3.3.1` - Cache d'images

### Utilitaires
- `intl: ^0.19.0` - Internationalisation
- `uuid: ^4.4.0` - Génération d'IDs
- `shimmer: ^3.0.0` - Effet de chargement

## 🚀 Déploiement

### Android
```bash
# Build debug
flutter build apk --debug

# Build release
flutter build apk --release

# Build bundle
flutter build appbundle --release
```

### iOS
```bash
# Build iOS
flutter build ios --release
```

### Web
```bash
# Build web
flutter build web --release
```

## 🔧 Configuration

### Variables d'Environnement
- Configuration dans `app_config.dart`
- Constantes centralisées
- Facilement modifiables

### Thème
- Support clair/sombre
- Couleurs personnalisables
- Typographie cohérente
- Espacements standardisés

## 📈 Performance

### Optimisations
- `const` constructors partout où possible
- `ListView.builder` pour les listes longues
- Cache d'images
- Lazy loading des données

### Monitoring
- `flutter analyze` pour la qualité du code
- `flutter test` pour les tests
- Profiling avec Flutter Inspector

## 🐛 Débogage

### Outils
- Flutter Inspector
- Debug Console
- Hot Reload/Restart
- Logs détaillés

### Bonnes Pratiques
- Logs informatifs
- Gestion d'erreurs robuste
- Tests unitaires
- Code documenté

## 🔄 Maintenance

### Mise à Jour
- `flutter pub upgrade` pour les dépendances
- Tests après chaque mise à jour
- Documentation à jour

### Ajout de Fonctionnalités
1. Créer les modèles nécessaires
2. Implémenter les services
3. Créer les widgets
4. Ajouter les écrans
5. Mettre à jour les tests
6. Documenter les changements

---

**Note** : Ce guide est destiné aux développeurs travaillant sur l'application MundoLibro. Il est important de suivre ces conventions pour maintenir la cohérence et la qualité du code.
