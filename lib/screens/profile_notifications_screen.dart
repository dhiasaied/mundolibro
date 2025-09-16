import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../utils/app_theme.dart';
import '../utils/app_bar_helper.dart';
import '../providers/app_provider.dart';
import '../models/notification_model.dart';

class ProfileNotificationsScreen extends StatelessWidget {
  const ProfileNotificationsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final app = Provider.of<AppProvider>(context);
    final notifs = app.notifications;
    return Scaffold(
      extendBodyBehindAppBar: true,
      appBar: MundoAppBar.build(
        title: 'Notifications',
        transparent: true,
        actions: [
          if (notifs.any((n) => !n.isRead))
            IconButton(
              icon: const Icon(Icons.done_all),
              tooltip: 'Tout marquer comme lu',
              onPressed: () => app.markAllNotificationsAsRead(),
            ),
        ],
      ),
      body: Stack(
        children: [
          Container(
            height: 220,
            decoration: const BoxDecoration(
              gradient: LinearGradient(
                colors: [AppTheme.primaryColor, Color(0xFF42A5F5)],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
            ),
          ),
          SafeArea(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
              itemCount: notifs.length + 1,
              itemBuilder: (context, index) {
                if (index == 0) {
                  return _NotificationFilters(
                    showUnread: notifs.any((n) => !n.isRead),
                    onToggleUnread: () => app.markAllNotificationsAsRead(),
                  );
                }
                final n = notifs[index - 1];
                return Card(
                  elevation: 2,
                  margin: const EdgeInsets.only(bottom: 12),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                  child: ListTile(
                    leading: CircleAvatar(
                      backgroundColor: (n.isRead ? Colors.grey : AppTheme.primaryColor).withOpacity(0.12),
                      child: Icon(n.type.icon, color: n.isRead ? Colors.grey : AppTheme.primaryColor),
                    ),
                    title: Text(n.title, style: TextStyle(fontWeight: n.isRead ? FontWeight.w500 : FontWeight.w700)),
                    subtitle: Text(n.message),
                    trailing: n.isRead
                        ? null
                        : TextButton(
                            onPressed: () => app.markNotificationAsRead(n.id),
                            child: const Text('Marquer lu'),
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

class _NotificationFilters extends StatelessWidget {
  const _NotificationFilters({required this.showUnread, required this.onToggleUnread});

  final bool showUnread;
  final VoidCallback onToggleUnread;

  @override
  Widget build(BuildContext context) {
    return Card(
      elevation: 2,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Row(
          children: [
            const Icon(Icons.tune, color: AppTheme.primaryColor),
            const SizedBox(width: 8),
            const Text('Filtrer'),
            const Spacer(),
            FilterChip(label: const Text('Toutes'), selected: !showUnread, onSelected: (_) {}),
            const SizedBox(width: 8),
            FilterChip(label: const Text('Non lues'), selected: showUnread, onSelected: (_) => onToggleUnread()),
          ],
        ),
      ),
    );
  }
}
