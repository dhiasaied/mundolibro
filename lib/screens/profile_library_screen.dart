import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../utils/app_bar_helper.dart';
import '../providers/app_provider.dart';

class ProfileLibraryScreen extends StatelessWidget {
  const ProfileLibraryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppProvider>(context);
    final books = app.localDataService.getAllBooks().take(8).toList();
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: MundoAppBar.build(title: 'Ma bibliothèque', transparent: true),
      body: Stack(
        children: [
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, Color(0xFF66BB6A)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: books.isEmpty
                ? Center(child: Text('Aucun livre', style: TextStyle(color: Colors.grey[600])))
                : Column(
                    children: [
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
                        child: _LibraryFilters(),
                      ),
                      Expanded(
                        child: GridView.builder(
                          padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
                          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            childAspectRatio: 0.66,
                            crossAxisSpacing: 12,
                            mainAxisSpacing: 12,
                          ),
                          itemCount: books.length,
                          itemBuilder: (context, index) {
                            final book = books[index];
                            return _BookTile(title: book.title, author: book.author, cover: book.coverImageUrl);
                          },
                        ),
                      ),
                    ],
                  ),
          ),
        ],
      ),
    );
  }
}

class _LibraryFilters extends StatefulWidget {
  @override
  State<_LibraryFilters> createState() => _LibraryFiltersState();
}

class _LibraryFiltersState extends State<_LibraryFilters> {
  String _selected = 'Tous';

  @override
  Widget build(BuildContext context) {
    final filters = ['Tous', 'Lu', 'En cours', 'À lire'];
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        children: [
          for (final f in filters)
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: ChoiceChip(
                label: Text(f),
                selected: _selected == f,
                onSelected: (_) => setState(() => _selected = f),
              ),
            ),
        ],
      ),
    );
  }
}

class _BookTile extends StatelessWidget {
  const _BookTile({required this.title, required this.author, required this.cover});

  final String title;
  final String author;
  final String cover;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: () {},
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Stack(
              children: [
                Positioned.fill(
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: cover.startsWith('assets/')
                        ? Image.asset(cover, fit: BoxFit.cover)
                        : Image.network(cover, fit: BoxFit.cover),
                  ),
                ),
                Positioned(
                  right: 8,
                  top: 8,
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.black.withOpacity(0.35),
                      borderRadius: BorderRadius.circular(20),
                    ),
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    child: const Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [Icon(Icons.menu_book, color: Colors.white, size: 14), SizedBox(width: 4), Text('Livre', style: TextStyle(color: Colors.white, fontSize: 12))],
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 6),
          Text(title, maxLines: 2, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.w700)),
          Text(author, maxLines: 1, overflow: TextOverflow.ellipsis, style: TextStyle(color: Colors.grey[600])),
        ],
      ),
    );
  }
}
