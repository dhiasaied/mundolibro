import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../utils/app_bar_helper.dart';
import '../providers/app_provider.dart';
import '../models/order.dart';

class ProfileOrdersScreen extends StatelessWidget {
  const ProfileOrdersScreen({super.key});

  @override
  Widget build(BuildContext context) {
    Provider.of<AppProvider>(context); // keep provider wired for future use
    // No persistent orders store in this demo; show empty state
    final List<Order> orders = const [];
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: MundoAppBar.build(title: 'Mes commandes', transparent: true),
      body: Stack(
        children: [
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, Color(0xFF26C6DA)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: orders.isEmpty
                ? _buildEmpty(context)
                : ListView.builder(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
                    itemCount: orders.length,
                    itemBuilder: (context, index) {
                      final order = orders[index];
                      return _OrderTimelineTile(order: order, isFirst: index == 0, isLast: index == orders.length - 1);
                    },
                  ),
          ),
        ],
      ),
    );
  }

  Widget _buildEmpty(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 90, 16, 24),
      children: [
        Card(
          elevation: 4,
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(color: AppTheme.primaryColor.withOpacity(0.1), shape: BoxShape.circle),
                  child: const Icon(Icons.receipt_long, size: 48, color: AppTheme.primaryColor),
                ),
                const SizedBox(height: 16),
                Text('Aucune commande', style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                const SizedBox(height: 8),
                Text('Lorsque vous passez une commande, vous la verrez ici avec un suivi clair et détaillé.', textAlign: TextAlign.center, style: TextStyle(color: Colors.grey[600])),
                const SizedBox(height: 20),
                FilledButton.icon(
                  style: FilledButton.styleFrom(backgroundColor: AppTheme.primaryColor),
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(Icons.explore),
                  label: const Text('Explorer des livres'),
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }
}

class _OrderTimelineTile extends StatelessWidget {
  const _OrderTimelineTile({required this.order, required this.isFirst, required this.isLast});

  final Order order;
  final bool isFirst;
  final bool isLast;

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Positioned(
          left: 28,
          top: 0,
          bottom: 0,
          child: Container(
            width: 2,
            color: Colors.grey.withOpacity(0.3),
          ),
        ),
        Container(
          margin: const EdgeInsets.symmetric(vertical: 8),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                margin: const EdgeInsets.only(top: 8),
                width: 16,
                height: 16,
                decoration: const BoxDecoration(color: AppTheme.primaryColor, shape: BoxShape.circle),
              ),
              const SizedBox(width: 24),
              Expanded(
                child: Card(
                  elevation: 2,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    contentPadding: const EdgeInsets.all(16),
                    title: Text('Commande #${order.id}', style: const TextStyle(fontWeight: FontWeight.w700)),
                    subtitle: Text('${order.items.length} articles • ${order.finalAmount.toStringAsFixed(2)} €'),
                    trailing: const Icon(Icons.chevron_right),
                    onTap: () {},
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
