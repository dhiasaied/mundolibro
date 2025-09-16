import 'package:flutter/material.dart';
import '../utils/app_theme.dart';

class FilterBottomSheet extends StatefulWidget {
  final String selectedCategory;
  final String selectedGenre;
  final double minPrice;
  final double maxPrice;
  final double minRating;
  final Function(String, String, double, double, double) onApplyFilters;

  const FilterBottomSheet({
    super.key,
    required this.selectedCategory,
    required this.selectedGenre,
    required this.minPrice,
    required this.maxPrice,
    required this.minRating,
    required this.onApplyFilters,
  });

  @override
  State<FilterBottomSheet> createState() => _FilterBottomSheetState();
}

class _FilterBottomSheetState extends State<FilterBottomSheet> {
  late String _selectedCategory;
  late String _selectedGenre;
  late double _minPrice;
  late double _maxPrice;
  late double _minRating;

  final List<String> _categories = [
    'Fiction',
    'Science-Fiction',
    'Fantasy',
    'Mystère',
    'Philosophie',
    'Histoire',
    'Littérature',
  ];

  final List<String> _genres = [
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

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.selectedCategory;
    _selectedGenre = widget.selectedGenre;
    _minPrice = widget.minPrice;
    _maxPrice = widget.maxPrice;
    _minRating = widget.minRating;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: MediaQuery.of(context).size.height * 0.8,
      decoration: const BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(20),
        ),
      ),
      child: Column(
        children: [
          // Handle
          Container(
            margin: const EdgeInsets.only(top: 12),
            width: 40,
            height: 4,
            decoration: BoxDecoration(
              color: Colors.grey[300],
              borderRadius: BorderRadius.circular(2),
            ),
          ),

          // Header
          Padding(
            padding: const EdgeInsets.all(20),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Filtres',
                  style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                TextButton(
                  onPressed: () {
                    setState(() {
                      _selectedCategory = '';
                      _selectedGenre = '';
                      _minPrice = 0;
                      _maxPrice = 100;
                      _minRating = 0;
                    });
                  },
                  child: const Text('Réinitialiser'),
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Catégorie
                  _buildSectionTitle('Catégorie'),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _categories.map((category) {
                      final isSelected = _selectedCategory == category;
                      return FilterChip(
                        label: Text(category),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedCategory = selected ? category : '';
                          });
                        },
                        selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                        checkmarkColor: AppTheme.primaryColor,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // Genre
                  _buildSectionTitle('Genre'),
                  const SizedBox(height: 12),
                  Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: _genres.map((genre) {
                      final isSelected = _selectedGenre == genre;
                      return FilterChip(
                        label: Text(genre),
                        selected: isSelected,
                        onSelected: (selected) {
                          setState(() {
                            _selectedGenre = selected ? genre : '';
                          });
                        },
                        selectedColor: AppTheme.primaryColor.withOpacity(0.2),
                        checkmarkColor: AppTheme.primaryColor,
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 24),

                  // Prix
                  _buildSectionTitle('Prix (€)'),
                  const SizedBox(height: 12),
                  RangeSlider(
                    values: RangeValues(_minPrice, _maxPrice),
                    min: 0,
                    max: 100,
                    divisions: 20,
                    labels: RangeLabels(
                      '${_minPrice.toStringAsFixed(0)}€',
                      '${_maxPrice.toStringAsFixed(0)}€',
                    ),
                    onChanged: (values) {
                      setState(() {
                        _minPrice = values.start;
                        _maxPrice = values.end;
                      });
                    },
                    activeColor: AppTheme.primaryColor,
                  ),

                  const SizedBox(height: 24),

                  // Note minimum
                  _buildSectionTitle('Note minimum'),
                  const SizedBox(height: 12),
                  Slider(
                    value: _minRating,
                    min: 0,
                    max: 5,
                    divisions: 10,
                    label: '${_minRating.toStringAsFixed(1)} ⭐',
                    onChanged: (value) {
                      setState(() {
                        _minRating = value;
                      });
                    },
                    activeColor: AppTheme.primaryColor,
                  ),

                  const SizedBox(height: 40),
                ],
              ),
            ),
          ),

          // Boutons
          Container(
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.grey[50],
              border: Border(
                top: BorderSide(
                  color: Colors.grey[200]!,
                  width: 1,
                ),
              ),
            ),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton(
                    onPressed: () {
                      Navigator.pop(context);
                    },
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Annuler'),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: ElevatedButton(
                    onPressed: () {
                      widget.onApplyFilters(
                        _selectedCategory,
                        _selectedGenre,
                        _minPrice,
                        _maxPrice,
                        _minRating,
                      );
                      Navigator.pop(context);
                    },
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    child: const Text('Appliquer'),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return Text(
      title,
      style: Theme.of(context).textTheme.titleMedium?.copyWith(
        fontWeight: FontWeight.bold,
        color: AppTheme.textPrimaryColor,
      ),
    );
  }
}
