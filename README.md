# MundoLibro - Application de Librairie en Ligne

Une application Flutter complète de librairie en ligne avec une interface moderne, intuitive et responsive.

## 🚀 Fonctionnalités

### Interfaces principales
- **Splash Screen** : Logo et animation au démarrage
- **Accueil** : Livres en vedette, meilleures ventes, promotions, carrousel interactif
- **Catalogue/Catégories** : Affichage des livres avec filtres (auteur, genre, prix, nouveautés)
- **Recherche avancée** : Suggestions et filtres dynamiques
- **Fiche produit** : Couverture, résumé, prix, avis simulés, bouton "Ajouter au panier"
- **Panier** : Gestion locale des articles, calcul automatique du total
- **Paiement simulé** : Choix du mode de paiement et récapitulatif (sans transaction réelle)
- **Profil utilisateur** : Informations personnelles et historique sauvegardés en local
- **Notifications locales** : Rappels d'offres, commandes et nouveautés
- **Support/Aide** : FAQ et tutoriels intégrés
- **Bibliothèque personnelle** : Livres achetés (stockés localement)
- **Commentaires & avis** : Ajout/lecture d'avis depuis les données locales
- **Favoris/Liste de souhaits** : Sauvegarde locale pour consultation future
- **Paramètres** : Thème clair/sombre, langue, notifications
- **Historique d'activité** : Suivi des interactions locales

### Particularités techniques
- **Widgets réutilisables** et animations fluides pour un rendu professionnel
- **Gestion entièrement locale** (aucune base de données distante)
- **Maintenable et extensible** si une base de données ou API devait être ajoutée ultérieurement
- **Charte graphique unifiée** (couleurs, typographie, icônes, mise en page)

## 📱 Captures d'écran

L'application propose une interface moderne avec :
- Design Material 3
- Thème clair et sombre
- Animations fluides
- Interface responsive
- Navigation intuitive

## 🛠️ Installation

### Prérequis
- Flutter SDK (version 3.6.1 ou supérieure)
- Dart SDK
- Android Studio / VS Code
- Émulateur Android ou appareil physique

### Étapes d'installation

1. **Cloner le projet**
   ```bash
   git clone <repository-url>
   cd mundolibro
   ```

2. **Installer les dépendances**
   ```bash
   flutter pub get
   ```

3. **Lancer l'application**
   ```bash
   flutter run
   ```

## 📦 Dépendances principales

- **provider** : Gestion d'état
- **shared_preferences** : Stockage local
- **flutter_staggered_animations** : Animations
- **carousel_slider** : Carrousel d'images
- **shimmer** : Effet de chargement
- **cached_network_image** : Cache d'images
- **intl** : Internationalisation
- **uuid** : Génération d'identifiants uniques

## 🏗️ Architecture

### Structure du projet
```
lib/
├── models/           # Modèles de données
├── services/         # Services de données
├── providers/        # Gestion d'état
├── screens/          # Écrans de l'application
├── widgets/          # Widgets réutilisables
├── utils/            # Utilitaires (thème, etc.)
└── main.dart         # Point d'entrée
```

### Modèles de données
- **Book** : Informations sur les livres
- **User** : Profil utilisateur
- **CartItem** : Articles du panier
- **Order** : Commandes
- **Review** : Avis et commentaires
- **AppNotification** : Notifications

### Services
- **BookService** : Gestion des livres (données simulées)
- **UserService** : Gestion des utilisateurs
- **CartService** : Gestion du panier
- **NotificationService** : Gestion des notifications

## 🎨 Thème et Design

L'application utilise une charte graphique unifiée :
- **Couleurs principales** : Vert (#2E7D32) et Orange (#FF9800)
- **Typographie** : Material Design 3
- **Animations** : Flutter Staggered Animations
- **Icônes** : Material Icons et Cupertino Icons

## 🔧 Fonctionnalités techniques

### Gestion d'état
- Utilisation de Provider pour la gestion d'état globale
- Services séparés pour chaque domaine métier
- Persistance locale avec SharedPreferences

### Navigation
- Navigation par onglets avec BottomNavigationBar
- Navigation par pile avec Navigator
- Transitions fluides entre écrans

### Données simulées
- 10 livres de démonstration avec données complètes
- Utilisateur par défaut configuré
- Notifications d'exemple
- Avis et commentaires simulés

## 🚀 Déploiement

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## 📝 Notes de développement

- L'application est entièrement fonctionnelle en mode local
- Aucune connexion réseau requise pour les fonctionnalités de base
- Facilement extensible pour ajouter une API backend
- Code bien structuré et commenté
- Respect des bonnes pratiques Flutter

## 🤝 Contribution

1. Fork le projet
2. Créer une branche feature (`git checkout -b feature/AmazingFeature`)
3. Commit les changements (`git commit -m 'Add some AmazingFeature'`)
4. Push vers la branche (`git push origin feature/AmazingFeature`)
5. Ouvrir une Pull Request

## 📄 Licence

Ce projet est sous licence MIT. Voir le fichier `LICENSE` pour plus de détails.

## 👨‍💻 Auteur

Développé avec ❤️ en Flutter

---

**MundoLibro** - Votre librairie en ligne moderne et intuitive !