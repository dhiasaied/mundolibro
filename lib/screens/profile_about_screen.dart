import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../utils/app_bar_helper.dart';

class ProfileAboutScreen extends StatelessWidget {
  const ProfileAboutScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: MundoAppBar.build(title: 'À propos', transparent: true),
      body: Stack(
        children: [
          Container(
            height: 260,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, Color(0xFFAB47BC)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                Card(
                  elevation: 6,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Row(
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            color: AppTheme.primaryColor.withOpacity(0.1),
                            borderRadius: BorderRadius.circular(16),
                          ),
                          padding: const EdgeInsets.all(16),
                          child: const Icon(Icons.menu_book, color: AppTheme.primaryColor, size: 40),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: const [
                              Text('MundoLibro', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
                              SizedBox(height: 4),
                              Text('Version 1.0.0'),
                            ],
                          ),
                        ),
                        FilledButton(
                          style: FilledButton.styleFrom(backgroundColor: AppTheme.primaryColor),
                          onPressed: () {},
                          child: const Text('Site web'),
                        ),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 12),
                _AboutSection(
                  icon: Icons.info_outline,
                  title: 'Description',
                  content: 'Application de librairie en ligne avec données locales. Parcourez, ajoutez au panier et gérez votre profil.',
                ),
                const SizedBox(height: 12),
                _AboutSection(
                  icon: Icons.favorite_outline,
                  title: 'Notre mission',
                  content: 'Inspirer la lecture et rendre les livres accessibles à tous, partout.',
                ),
                const SizedBox(height: 12),
                _AboutSection(
                  icon: Icons.copyright,
                  title: 'Crédits',
                  content: '© 2025 MundoLibro. Tous droits réservés.',
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _AboutSection extends StatelessWidget {
  const _AboutSection({required this.icon, required this.title, required this.content});

  final IconData icon;
  final String title;
  final String content;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Icon(icon, color: AppTheme.primaryColor),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(content),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
