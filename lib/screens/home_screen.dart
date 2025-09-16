import 'package:flutter/material.dart';
import 'package:carousel_slider/carousel_slider.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'dart:ui';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/book_card.dart';
import '../widgets/section_header.dart';
import '../widgets/search_bar_widget.dart';
import 'catalog_screen.dart';
import 'book_detail_screen.dart';
import 'search_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentCarouselIndex = 0;
  final CarouselSliderController _carouselController = CarouselSliderController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Consumer<AppProvider>(
        builder: (context, appProvider, child) {
          if (appProvider.isLoading) {
            return const Center(
              child: CircularProgressIndicator(
                color: AppTheme.primaryColor,
              ),
            );
          }

          if (appProvider.error.isNotEmpty) {
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.error_outline,
                    size: 64,
                    color: Colors.red[300],
                  ),
                  const SizedBox(height: 16),
                  Text(
                    'Une erreur est survenue',
                    style: Theme.of(context).textTheme.headlineSmall,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    appProvider.error,
                    style: Theme.of(context).textTheme.bodyMedium,
                    textAlign: TextAlign.center,
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () => appProvider.initializeApp(),
                    child: const Text('Réessayer'),
                  ),
                ],
              ),
            );
          }

          return RefreshIndicator(
            onRefresh: () async {
              await appProvider.initializeApp();
            },
            child: CustomScrollView(
              slivers: [
                // App Bar avec recherche - Enhanced with glassmorphism
                SliverAppBar(
                  expandedHeight: 140,
                  floating: false,
                  pinned: true,
                  backgroundColor: Colors.transparent,
                  flexibleSpace: FlexibleSpaceBar(
                    title: null,
                    background: Container(
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [
                            AppTheme.primaryColor,
                            AppTheme.primaryLightColor,
                            AppTheme.accentColor,
                          ],
                          stops: [0.0, 0.6, 1.0],
                        ),
                      ),
                      child: Stack(
                        children: [
                          // Decorative background elements
                          Positioned(
                            top: -50,
                            right: -50,
                            child: Container(
                              width: 200,
                              height: 200,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.1),
                              ),
                            ),
                          ),
                          Positioned(
                            bottom: -30,
                            left: -30,
                            child: Container(
                              width: 150,
                              height: 150,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: Colors.white.withOpacity(0.05),
                              ),
                            ),
                          ),
                          // Search bar with glassmorphism
                          Positioned(
                            top: 12,
                            left: 16,
                            right: 16,
                            child: SafeArea(
                              bottom: false,
                              child: Row(
                                children: [
                                  Container(
                                    width: 36,
                                    height: 36,
                                    decoration: const BoxDecoration(
                                      shape: BoxShape.circle,
                                      color: Colors.white24,
                                    ),
                                    child: const Icon(
                                      Icons.menu_book_rounded,
                                      color: Colors.white,
                                      size: 20,
                                    ),
                                  ),
                                  const SizedBox(width: 10),
                                  const Text(
                                    'MundoLibro',
                                    style: TextStyle(
                                      color: Colors.white,
                                      fontSize: 18,
                                      fontWeight: FontWeight.w700,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                          
                          // Search bar with glassmorphism
                          Positioned(
                            bottom: 20,
                            left: 16,
                            right: 16,
                            child: SearchBarWidget(
                              readOnly: true,
                              glass: true,
                              onTap: () {
                                Navigator.push(
                                  context,
                                  MaterialPageRoute(
                                    builder: (context) => const SearchScreen(),
                                  ),
                                );
                              },
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                // Carrousel des livres en vedette
                SliverToBoxAdapter(
                  child: _buildFeaturedCarousel(appProvider),
                ),

                // Section des catégories
                SliverToBoxAdapter(
                  child: _buildCategoriesSection(),
                ),

                // Section des meilleures ventes
                SliverToBoxAdapter(
                  child: _buildBestsellersSection(appProvider),
                ),

                // Section des nouveautés
                SliverToBoxAdapter(
                  child: _buildNewBooksSection(appProvider),
                ),

                // Section des promotions
                SliverToBoxAdapter(
                  child: _buildOnSaleSection(appProvider),
                ),

                // Espace en bas
                const SliverToBoxAdapter(
                  child: SizedBox(height: 20),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _buildFeaturedCarousel(AppProvider appProvider) {
    final featuredBooks = appProvider.localDataService.getFeaturedBooks();
    
    if (featuredBooks.isEmpty) {
      return Container(
        margin: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SectionHeader(
              title: 'Livres en vedette',
              subtitle: 'Découvrez nos coups de cœur',
            ),
            const SizedBox(height: 16),
            Container(
              height: 220,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: [
                    Colors.grey[50]!,
                    Colors.grey[100]!,
                  ],
                ),
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: Colors.grey[200]!),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 20,
                    offset: const Offset(0, 10),
                  ),
                ],
              ),
              child: const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.book_outlined,
                      size: 48,
                      color: Colors.grey,
                    ),
                    SizedBox(height: 8),
                    Text(
                      'Aucun livre en vedette',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 16,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      );
    }

    return Container(
      margin: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Livres en vedette',
            subtitle: 'Découvrez nos coups de cœur',
          ),
          const SizedBox(height: 20),
          CarouselSlider.builder(
            carouselController: _carouselController,
            itemCount: featuredBooks.length,
            itemBuilder: (context, index, realIndex) {
              final book = featuredBooks[index];
              return GestureDetector(
                onTap: () {
                  Navigator.of(context).push(_buildBookRoute(book));
                },
                child: Container(
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.black.withOpacity(0.15),
                          blurRadius: 20,
                          offset: const Offset(0, 10),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          // Image de couverture
                          Container(
                            width: double.infinity,
                            height: 220,
                            decoration: BoxDecoration(
                              image: DecorationImage(
                                image: book.coverImageUrl.startsWith('assets/')
                                    ? AssetImage(book.coverImageUrl)
                                    : NetworkImage(book.coverImageUrl) as ImageProvider,
                                fit: BoxFit.cover,
                              ),
                            ),
                            child: book.coverImageUrl.isEmpty
                                ? Container(
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(
                                        begin: Alignment.topLeft,
                                        end: Alignment.bottomRight,
                                        colors: [
                                          Colors.grey[300]!,
                                          Colors.grey[400]!,
                                        ],
                                      ),
                                    ),
                                    child: const Icon(
                                      Icons.book,
                                      size: 48,
                                      color: Colors.grey,
                                    ),
                                  )
                                : null,
                          ),
                          // Overlay avec informations - Enhanced + Hero visual depth
                          Container(
                            width: double.infinity,
                            height: 220,
                            decoration: BoxDecoration(
                              gradient: LinearGradient(
                                begin: Alignment.topCenter,
                                end: Alignment.bottomCenter,
                                colors: [
                                  Colors.transparent,
                                  Colors.black.withOpacity(0.3),
                                  Colors.black.withOpacity(0.8),
                                ],
                                stops: const [0.0, 0.5, 1.0],
                              ),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(20),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                mainAxisAlignment: MainAxisAlignment.end,
                                children: [
                                  // Badge pour les promotions
                                  if (book.isOnSale)
                                    Container(
                                      padding: const EdgeInsets.symmetric(
                                        horizontal: 12,
                                        vertical: 6,
                                      ),
                                      decoration: BoxDecoration(
                                        color: AppTheme.onSaleColor,
                                        borderRadius: BorderRadius.circular(15),
                                        boxShadow: [
                                          BoxShadow(
                                            color: AppTheme.onSaleColor.withOpacity(0.3),
                                            blurRadius: 8,
                                            offset: const Offset(0, 4),
                                          ),
                                        ],
                                      ),
                                      child: Text(
                                        'PROMOTION',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                    ),
                                  const SizedBox(height: 12),
                                  Hero(
                                    tag: 'book_title_${book.id}',
                                    child: Material(
                                      color: Colors.transparent,
                                      child: Text(
                                        book.title,
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 20,
                                          fontWeight: FontWeight.bold,
                                          height: 1.2,
                                        ),
                                        maxLines: 2,
                                        overflow: TextOverflow.ellipsis,
                                      ),
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Text(
                                    'par ${book.author}',
                                    style: const TextStyle(
                                      color: Colors.white70,
                                      fontSize: 14,
                                      fontWeight: FontWeight.w500,
                                    ),
                                  ),
                                  const SizedBox(height: 12),
                                  Row(
                                    children: [
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 8,
                                          vertical: 4,
                                        ),
                                        decoration: BoxDecoration(
                                          color: Colors.amber.withOpacity(0.2),
                                          borderRadius: BorderRadius.circular(12),
                                          border: Border.all(
                                            color: Colors.amber.withOpacity(0.5),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          children: [
                                            const Icon(
                                              Icons.star,
                                              color: Colors.amber,
                                              size: 16,
                                            ),
                                            const SizedBox(width: 4),
                                            Text(
                                              book.rating.toString(),
                                              style: const TextStyle(
                                                color: Colors.white,
                                                fontSize: 14,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '${book.reviewCount} avis',
                                        style: const TextStyle(
                                          color: Colors.white70,
                                          fontSize: 12,
                                        ),
                                      ),
                                      const Spacer(),
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 8,
                                        ),
                                        decoration: BoxDecoration(
                                          gradient: const LinearGradient(
                                            colors: [
                                              AppTheme.primaryColor,
                                              AppTheme.primaryLightColor,
                                            ],
                                          ),
                                          borderRadius: BorderRadius.circular(15),
                                          boxShadow: [
                                            BoxShadow(
                                              color: AppTheme.primaryColor.withOpacity(0.3),
                                              blurRadius: 8,
                                              offset: const Offset(0, 4),
                                            ),
                                          ],
                                        ),
                                        child: Text(
                                          '${book.price.toStringAsFixed(2)} €',
                                          style: const TextStyle(
                                            color: Colors.white,
                                            fontSize: 16,
                                            fontWeight: FontWeight.bold,
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
            options: CarouselOptions(
              height: 220,
              viewportFraction: 0.85,
              autoPlay: true,
              autoPlayInterval: const Duration(seconds: 5),
              autoPlayAnimationDuration: const Duration(milliseconds: 1000),
              autoPlayCurve: Curves.easeInOutCubic,
              enlargeCenterPage: true,
              onPageChanged: (index, reason) {
                setState(() {
                  _currentCarouselIndex = index;
                });
              },
            ),
          ),
          const SizedBox(height: 20),
          // Indicateurs de page - Enhanced
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: featuredBooks.asMap().entries.map((entry) {
              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                width: _currentCarouselIndex == entry.key ? 24 : 8,
                height: 8,
                margin: const EdgeInsets.symmetric(horizontal: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4),
                  color: _currentCarouselIndex == entry.key
                      ? AppTheme.primaryColor
                      : Colors.grey.withOpacity(0.4),
                  boxShadow: _currentCarouselIndex == entry.key
                      ? [
                          BoxShadow(
                            color: AppTheme.primaryColor.withOpacity(0.3),
                            blurRadius: 8,
                            offset: const Offset(0, 2),
                          ),
                        ]
                      : null,
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  Route _buildBookRoute(book) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => BookDetailScreen(book: book),
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        final curve = CurvedAnimation(parent: animation, curve: Curves.easeInOutCubic);
        return FadeTransition(
          opacity: curve,
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.98, end: 1.0).animate(curve),
            child: child,
          ),
        );
      },
    );
  }

  Widget _buildCategoriesSection() {
    final categories = [
      {'name': 'Fiction', 'icon': Icons.book, 'color': AppTheme.primaryColor, 'gradient': [AppTheme.primaryColor, AppTheme.primaryLightColor]},
      {'name': 'Science-Fiction', 'icon': Icons.rocket_launch, 'color': AppTheme.accentColor, 'gradient': [AppTheme.accentColor, Colors.blue[300]!]},
      {'name': 'Fantasy', 'icon': Icons.auto_awesome, 'color': AppTheme.secondaryColor, 'gradient': [AppTheme.secondaryColor, Colors.orange[300]!]},
      {'name': 'Mystère', 'icon': Icons.search, 'color': AppTheme.warningColor, 'gradient': [AppTheme.warningColor, Colors.amber[300]!]},
      {'name': 'Philosophie', 'icon': Icons.psychology, 'color': AppTheme.successColor, 'gradient': [AppTheme.successColor, Colors.green[300]!]},
      {'name': 'Histoire', 'icon': Icons.history_edu, 'color': AppTheme.errorColor, 'gradient': [AppTheme.errorColor, Colors.red[300]!]},
    ];

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const SectionHeader(
            title: 'Catégories',
            subtitle: 'Explorez par genre',
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 120,
            child: ListView.builder(
              scrollDirection: Axis.horizontal,
              itemCount: categories.length,
              itemBuilder: (context, index) {
                final category = categories[index];
                return AnimationConfiguration.staggeredList(
                  position: index,
                  duration: const Duration(milliseconds: 375),
                  child: SlideAnimation(
                    horizontalOffset: 50.0,
                    child: FadeInAnimation(
                      child: GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => CatalogScreen(
                                category: category['name'] as String,
                              ),
                            ),
                          );
                        },
                        child: Container(
                          width: 90,
                          margin: const EdgeInsets.only(right: 16),
                          child: Column(
                            children: [
                              Container(
                                width: 70,
                                height: 70,
                                decoration: BoxDecoration(
                                  gradient: LinearGradient(
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    colors: (category['gradient'] as List<Color>),
                                  ),
                                  borderRadius: BorderRadius.circular(20),
                                  boxShadow: [
                                    BoxShadow(
                                      color: (category['color'] as Color).withOpacity(0.3),
                                      blurRadius: 15,
                                      offset: const Offset(0, 8),
                                    ),
                                  ],
                                ),
                                child: Icon(
                                  category['icon'] as IconData,
                                  color: Colors.white,
                                  size: 32,
                                  semanticLabel: 'Catégorie ${category['name']}',
                                ),
                              ),
                              const SizedBox(height: 12),
                              Text(
                                category['name'] as String,
                                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: AppTheme.textPrimaryColor,
                                ),
                                textAlign: TextAlign.center,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                                semanticsLabel: 'Catégorie ${category['name']}',
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBestsellersSection(AppProvider appProvider) {
    final bestsellers = appProvider.localDataService.getBestsellers();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Meilleures ventes',
            subtitle: 'Les plus populaires',
            onSeeAll: bestsellers.isNotEmpty ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CatalogScreen(
                    category: 'Bestsellers',
                  ),
                ),
              );
            } : null,
          ),
          const SizedBox(height: 16),
          if (bestsellers.isEmpty)
            _buildEmptyState(
              icon: Icons.trending_up,
              title: 'Aucune meilleure vente',
              subtitle: 'Les livres populaires apparaîtront ici',
            )
          else
            SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: bestsellers.length,
                itemBuilder: (context, index) {
                  final book = bestsellers[index];
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(milliseconds: 375),
                    child: SlideAnimation(
                      horizontalOffset: 50.0,
                      child: FadeInAnimation(
                        child: BookCard(
                          key: ValueKey('bestseller_${book.id}'),
                          book: book,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookDetailScreen(book: book),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildNewBooksSection(AppProvider appProvider) {
    final newBooks = appProvider.localDataService.getNewBooks();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Nouveautés',
            subtitle: 'Derniers ajouts',
            onSeeAll: newBooks.isNotEmpty ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CatalogScreen(
                    category: 'Nouveautés',
                  ),
                ),
              );
            } : null,
          ),
          const SizedBox(height: 16),
          if (newBooks.isEmpty)
            _buildEmptyState(
              icon: Icons.new_releases,
              title: 'Aucune nouveauté',
              subtitle: 'Les nouveaux livres apparaîtront ici',
            )
          else
            SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: newBooks.length,
                itemBuilder: (context, index) {
                  final book = newBooks[index];
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(milliseconds: 375),
                    child: SlideAnimation(
                      horizontalOffset: 50.0,
                      child: FadeInAnimation(
                        child: BookCard(
                          key: ValueKey('new_${book.id}'),
                          book: book,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookDetailScreen(book: book),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildOnSaleSection(AppProvider appProvider) {
    final onSaleBooks = appProvider.localDataService.getOnSaleBooks();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SectionHeader(
            title: 'Promotions',
            subtitle: 'Offres spéciales',
            onSeeAll: onSaleBooks.isNotEmpty ? () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const CatalogScreen(
                    category: 'Promotions',
                  ),
                ),
              );
            } : null,
          ),
          const SizedBox(height: 16),
          if (onSaleBooks.isEmpty)
            _buildEmptyState(
              icon: Icons.local_offer,
              title: 'Aucune promotion',
              subtitle: 'Les offres spéciales apparaîtront ici',
            )
          else
            SizedBox(
              height: 280,
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: onSaleBooks.length,
                itemBuilder: (context, index) {
                  final book = onSaleBooks[index];
                  return AnimationConfiguration.staggeredList(
                    position: index,
                    duration: const Duration(milliseconds: 375),
                    child: SlideAnimation(
                      horizontalOffset: 50.0,
                      child: FadeInAnimation(
                        child: BookCard(
                          key: ValueKey('sale_${book.id}'),
                          book: book,
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => BookDetailScreen(book: book),
                              ),
                            );
                          },
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEmptyState({
    required IconData icon,
    required String title,
    required String subtitle,
  }) {
    return Container(
      height: 220,
      margin: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Colors.grey[50]!,
            Colors.grey[100]!,
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey[200]!),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.grey[200],
                shape: BoxShape.circle,
              ),
              child: Icon(
                icon,
                size: 48,
                color: Colors.grey[500],
              ),
            ),
            const SizedBox(height: 16),
            Text(
              title,
              style: TextStyle(
                color: Colors.grey[600],
                fontSize: 18,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            Text(
              subtitle,
              style: TextStyle(
                color: Colors.grey[500],
                fontSize: 14,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
