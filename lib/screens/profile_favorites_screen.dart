import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../utils/app_bar_helper.dart';
import '../providers/app_provider.dart';

class ProfileFavoritesScreen extends StatelessWidget {
  const ProfileFavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppProvider>(context);
    final chips = app.currentUser?.favoriteGenres ?? [];
    final authors = app.currentUser?.favoriteAuthors ?? [];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: MundoAppBar.build(title: 'Mes favoris', transparent: true),
      body: Stack(
        children: [
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, Color(0xFFFF8A65)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                _SectionCard(
                  title: 'Genres favoris',
                  emptyText: 'Aucun genre favori',
                  children: chips
                      .map((g) => FilterChip(
                            selected: true,
                            onSelected: (_) {},
                            label: Text(g),
                          ))
                      .toList(),
                ),
                const SizedBox(height: 12),
                _SectionCard(
                  title: 'Auteurs favoris',
                  emptyText: 'Aucun auteur favori',
                  children: authors
                      .map((a) => InputChip(
                            avatar: const CircleAvatar(child: Icon(Icons.person, size: 16)),
                            label: Text(a),
                            onPressed: () {},
                          ))
                      .toList(),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        onPressed: () {},
        icon: const Icon(Icons.add),
        label: const Text('Ajouter'),
      ),
    );
  }
}

class _SectionCard extends StatelessWidget {
  const _SectionCard({required this.title, required this.emptyText, required this.children});

  final String title;
  final String emptyText;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 3,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            if (children.isEmpty)
              Text(emptyText, style: TextStyle(color: Colors.grey[600]))
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: children,
              ),
          ],
        ),
      ),
    );
  }
}
