import 'package:flutter/material.dart';
import 'package:flutter_staggered_animations/flutter_staggered_animations.dart';
import 'package:provider/provider.dart';
import 'dart:ui';
import '../providers/app_provider.dart';
import '../utils/app_theme.dart';
import '../widgets/book_card.dart';
import '../widgets/filter_bottom_sheet.dart';
import 'book_detail_screen.dart';

class CatalogScreen extends StatefulWidget {
  final String? category;
  final String? searchQuery;

  const CatalogScreen({
    super.key,
    this.category,
    this.searchQuery,
  });

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  List<dynamic> _books = [];
  bool _isLoading = false;
  String _sortBy = 'relevance';
  String _selectedCategory = '';
  String _selectedGenre = '';
  double _minPrice = 0;
  double _maxPrice = 100;
  double _minRating = 0;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.category ?? '';
    _loadBooks();
  }

  void _loadBooks() {
    setState(() {
      _isLoading = true;
    });

    final appProvider = Provider.of<AppProvider>(context, listen: false);
    List<dynamic> books = [];

    if (widget.searchQuery != null && widget.searchQuery!.isNotEmpty) {
      books = appProvider.bookService.searchBooks(widget.searchQuery!);
    } else if (widget.category != null) {
      switch (widget.category!) {
        case 'Bestsellers':
          books = appProvider.bookService.getBestsellers();
          break;
        case 'Nouveautés':
          books = appProvider.bookService.getNewBooks();
          break;
        case 'Promotions':
          books = appProvider.bookService.getOnSaleBooks();
          break;
        default:
          books = appProvider.bookService.getBooksByCategory(widget.category!);
      }
    } else {
      books = appProvider.bookService.getAllBooks();
    }

    // Appliquer les filtres
    books = _applyFilters(books);

    // Appliquer le tri
    books = _applySorting(books);

    setState(() {
      _books = books;
      _isLoading = false;
    });
  }

  List<dynamic> _applyFilters(List<dynamic> books) {
    return books.where((book) {
      // Filtre par catégorie
      if (_selectedCategory.isNotEmpty && book.category != _selectedCategory) {
        return false;
      }

      // Filtre par genre
      if (_selectedGenre.isNotEmpty && !book.genres.contains(_selectedGenre)) {
        return false;
      }

      // Filtre par prix
      if (book.price < _minPrice || book.price > _maxPrice) {
        return false;
      }

      // Filtre par note
      if (book.rating < _minRating) {
        return false;
      }

      return true;
    }).toList();
  }

  List<dynamic> _applySorting(List<dynamic> books) {
    switch (_sortBy) {
      case 'price_asc':
        books.sort((a, b) => a.price.compareTo(b.price));
        break;
      case 'price_desc':
        books.sort((a, b) => b.price.compareTo(a.price));
        break;
      case 'rating':
        books.sort((a, b) => b.rating.compareTo(a.rating));
        break;
      case 'newest':
        books.sort((a, b) => b.publicationDate.compareTo(a.publicationDate));
        break;
      case 'title':
        books.sort((a, b) => a.title.compareTo(b.title));
        break;
      default: // relevance
        // Garder l'ordre par défaut
        break;
    }
    return books;
  }

  void _showFilterBottomSheet() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => FilterBottomSheet(
        selectedCategory: _selectedCategory,
        selectedGenre: _selectedGenre,
        minPrice: _minPrice,
        maxPrice: _maxPrice,
        minRating: _minRating,
        onApplyFilters: (category, genre, minPrice, maxPrice, minRating) {
          setState(() {
            _selectedCategory = category;
            _selectedGenre = genre;
            _minPrice = minPrice;
            _maxPrice = maxPrice;
            _minRating = minRating;
          });
          _loadBooks();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.1),
            borderRadius: BorderRadius.circular(20),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Text(
            widget.category ?? 'Catalogue',
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.bold,
              fontSize: 18,
            ),
          ),
        ),
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.white,
        elevation: 0,
        flexibleSpace: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
              colors: [
                AppTheme.primaryColor,
                AppTheme.primaryLightColor,
                AppTheme.accentColor,
              ],
              stops: const [0.0, 0.6, 1.0],
            ),
          ),
          child: Stack(
            children: [
              // Decorative background elements
              Positioned(
                top: -30,
                right: -30,
                child: Container(
                  width: 120,
                  height: 120,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.1),
                  ),
                ),
              ),
              Positioned(
                bottom: -20,
                left: -20,
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: Colors.white.withOpacity(0.05),
                  ),
                ),
              ),
            ],
          ),
        ),
        actions: [
          Container(
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.15),
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: Colors.white.withOpacity(0.3)),
            ),
            child: IconButton(
              icon: const Icon(Icons.filter_list, color: Colors.white),
              onPressed: _showFilterBottomSheet,
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          // Barre de tri - Enhanced
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
                colors: [
                  Colors.white,
                  Colors.grey[50]!,
                ],
              ),
              borderRadius: BorderRadius.circular(16),
              border: Border.all(color: Colors.grey[200]!),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.05),
                  blurRadius: 15,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: AppTheme.primaryColor.withOpacity(0.1),
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppTheme.primaryColor.withOpacity(0.3)),
                  ),
                  child: Text(
                    '${_books.length} livre${_books.length > 1 ? 's' : ''}',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: AppTheme.primaryColor,
                    ),
                  ),
                ),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  decoration: BoxDecoration(
                    color: Colors.grey[100],
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: Colors.grey[300]!),
                  ),
                  child: DropdownButton<String>(
                    value: _sortBy,
                    underline: Container(),
                    icon: Icon(Icons.keyboard_arrow_down, color: AppTheme.primaryColor),
                    style: TextStyle(
                      color: AppTheme.textPrimaryColor,
                      fontWeight: FontWeight.w500,
                    ),
                    items: const [
                      DropdownMenuItem(
                        value: 'relevance',
                        child: Text('Pertinence'),
                      ),
                      DropdownMenuItem(
                        value: 'price_asc',
                        child: Text('Prix croissant'),
                      ),
                      DropdownMenuItem(
                        value: 'price_desc',
                        child: Text('Prix décroissant'),
                      ),
                      DropdownMenuItem(
                        value: 'rating',
                        child: Text('Note'),
                      ),
                      DropdownMenuItem(
                        value: 'newest',
                        child: Text('Plus récent'),
                      ),
                      DropdownMenuItem(
                        value: 'title',
                        child: Text('Titre'),
                      ),
                    ],
                    onChanged: (value) {
                      setState(() {
                        _sortBy = value!;
                      });
                      _loadBooks();
                    },
                  ),
                ),
              ],
            ),
          ),

          // Liste des livres - Enhanced
          Expanded(
            child: _isLoading
                ? Center(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Container(
                          padding: const EdgeInsets.all(20),
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.1),
                            shape: BoxShape.circle,
                          ),
                          child: const CircularProgressIndicator(
                            color: AppTheme.primaryColor,
                            strokeWidth: 3,
                          ),
                        ),
                        const SizedBox(height: 16),
                        Text(
                          'Chargement des livres...',
                          style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                            color: AppTheme.textSecondaryColor,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ],
                    ),
                  )
                : _books.isEmpty
                    ? Center(
                        child: Container(
                          margin: const EdgeInsets.all(32),
                          padding: const EdgeInsets.all(32),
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
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Container(
                                padding: const EdgeInsets.all(20),
                                decoration: BoxDecoration(
                                  color: Colors.grey[200],
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons.search_off,
                                  size: 48,
                                  color: Colors.grey[500],
                                ),
                              ),
                              const SizedBox(height: 20),
                              Text(
                                'Aucun livre trouvé',
                                style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                                  color: Colors.grey[600],
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'Essayez de modifier vos filtres ou explorez d\'autres catégories',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: Colors.grey[500],
                                  height: 1.4,
                                ),
                                textAlign: TextAlign.center,
                              ),
                            ],
                          ),
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          childAspectRatio: 0.65,
                          crossAxisSpacing: 16,
                          mainAxisSpacing: 16,
                        ),
                        itemCount: _books.length,
                        itemBuilder: (context, index) {
                          final book = _books[index];
                          return AnimationConfiguration.staggeredGrid(
                            position: index,
                            duration: const Duration(milliseconds: 375),
                            columnCount: 2,
                            child: SlideAnimation(
                              verticalOffset: 50.0,
                              child: FadeInAnimation(
                                child: BookCard(
                                  book: book,
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => BookDetailScreen(book: book),
                                      ),
                                    );
                                  },
                                  onAddToCart: () {
                                    Provider.of<AppProvider>(context, listen: false)
                                        .addToCart(book.id);
                                    ScaffoldMessenger.of(context).showSnackBar(
                                      SnackBar(
                                        content: Text('${book.title} ajouté au panier'),
                                        backgroundColor: AppTheme.successColor,
                                        behavior: SnackBarBehavior.floating,
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(12),
                                        ),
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
}
