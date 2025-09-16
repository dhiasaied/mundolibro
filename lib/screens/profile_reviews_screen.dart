import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../utils/app_bar_helper.dart';

class ProfileReviewsScreen extends StatelessWidget {
  const ProfileReviewsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final reviews = const [
      {'title': 'Le Petit Prince', 'rating': 5.0, 'comment': 'Magnifique conte, intemporel.'},
      {'title': '1984', 'rating': 4.5, 'comment': 'Pertinent et glaçant.'},
    ];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: MundoAppBar.build(title: 'Mes avis', transparent: true),
      body: Stack(
        children: [
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, Color(0xFFFFC107)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: reviews.length,
              itemBuilder: (context, index) {
                final r = reviews[index];
                return _ReviewCard(
                  title: r['title'] as String,
                  rating: r['rating'] as double,
                  comment: r['comment'] as String,
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        onPressed: () {},
        icon: const Icon(Icons.rate_review),
        label: const Text('Rédiger un avis'),
      ),
    );
  }
}

class _ReviewCard extends StatelessWidget {
  const _ReviewCard({required this.title, required this.rating, required this.comment});

  final String title;
  final double rating;
  final String comment;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      margin: const EdgeInsets.only(bottom: 12),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.menu_book, color: AppTheme.primaryColor),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(title, style: const TextStyle(fontWeight: FontWeight.w700)),
                ),
                _Stars(rating: rating),
              ],
            ),
            const SizedBox(height: 8),
            Text(comment),
            const SizedBox(height: 8),
            Row(
              children: [
                Text('${rating.toStringAsFixed(1)}/5', style: TextStyle(color: Colors.grey[600])),
                const Spacer(),
                IconButton(onPressed: () {}, icon: const Icon(Icons.edit_outlined)),
                IconButton(onPressed: () {}, icon: const Icon(Icons.delete_outline)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _Stars extends StatelessWidget {
  const _Stars({required this.rating});

  final double rating;

  @override
  Widget build(BuildContext context) {
    final full = rating.floor();
    final half = (rating - full) >= 0.5;
    return Row(
      children: [
        for (int i = 0; i < 5; i++)
          Icon(
            i < full ? Icons.star : (i == full && half ? Icons.star_half : Icons.star_border),
            color: Colors.amber,
            size: 20,
          ),
      ],
    );
  }
}
