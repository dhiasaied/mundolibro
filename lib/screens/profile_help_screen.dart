import 'package:flutter/material.dart';
import '../utils/app_theme.dart';
import '../utils/app_bar_helper.dart';

class ProfileHelpScreen extends StatelessWidget {
  const ProfileHelpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final faqs = const [
      {'q': 'Comment passer une commande ?', 'a': 'Ajoutez les livres au panier puis validez dans "Commande".'},
      {'q': 'Comment contacter le support ?', 'a': 'Envoyez-nous un email à support@mundolibro.com.'},
    ];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: MundoAppBar.build(title: 'Aide et support', transparent: true),
      body: Stack(
        children: [
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, Color(0xFF8E24AA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              children: [
                _HelpCard(
                  title: 'FAQ',
                  child: Column(
                    children: [
                      for (final f in faqs)
                        Theme(
                          data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
                          child: ExpansionTile(
                            tilePadding: const EdgeInsets.symmetric(horizontal: 8),
                            childrenPadding: const EdgeInsets.only(left: 8, right: 8, bottom: 12),
                            title: Text(f['q']!),
                            children: [Text(f['a']!)],
                          ),
                        ),
                    ],
                  ),
                ),
                const SizedBox(height: 12),
                _HelpCard(
                  title: 'Contact',
                  child: Column(
                    children: [
                      ListTile(
                        leading: const Icon(Icons.email),
                        title: const Text('support@mundolibro.com'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {},
                      ),
                      const Divider(height: 1),
                      ListTile(
                        leading: const Icon(Icons.chat_bubble_outline),
                        title: const Text('Chat en direct'),
                        trailing: const Icon(Icons.chevron_right),
                        onTap: () {},
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        backgroundColor: AppTheme.primaryColor,
        onPressed: () {},
        icon: const Icon(Icons.support_agent),
        label: const Text('Contacter le support'),
      ),
    );
  }
}

class _HelpCard extends StatelessWidget {
  const _HelpCard({required this.title, required this.child});

  final String title;
  final Widget child;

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
            const SizedBox(height: 8),
            child,
          ],
        ),
      ),
    );
  }
}
