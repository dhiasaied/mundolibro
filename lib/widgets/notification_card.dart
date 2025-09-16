import 'package:flutter/material.dart';
import 'package:intl/intl.dart';
import '../models/notification_model.dart';
import '../utils/app_theme.dart';

class NotificationCard extends StatelessWidget {
  final AppNotification notification;
  final VoidCallback onTap;
  final VoidCallback onDelete;

  const NotificationCard({
    super.key,
    required this.notification,
    required this.onTap,
    required this.onDelete,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      color: notification.isRead ? Colors.white : AppTheme.primaryColor.withOpacity(0.05),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getNotificationColor().withOpacity(0.1),
          child: Icon(
            _getNotificationIcon(),
            color: _getNotificationColor(),
            size: 24,
          ),
        ),
        title: Text(
          notification.title,
          style: Theme.of(context).textTheme.titleMedium?.copyWith(
            fontWeight: notification.isRead ? FontWeight.normal : FontWeight.bold,
          ),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 4),
            Text(
              notification.message,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppTheme.textSecondaryColor,
              ),
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            const SizedBox(height: 8),
            Text(
              _formatDate(notification.createdAt),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: AppTheme.textHintColor,
              ),
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            PopupMenuItem(
              value: 'mark_read',
              enabled: !notification.isRead,
              child: const Row(
                children: [
                  Icon(Icons.mark_email_read, size: 16),
                  SizedBox(width: 8),
                  Text('Marquer comme lu'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, size: 16, color: AppTheme.errorColor),
                  SizedBox(width: 8),
                  Text('Supprimer', style: TextStyle(color: AppTheme.errorColor)),
                ],
              ),
            ),
          ],
          onSelected: (value) {
            switch (value) {
              case 'mark_read':
                onTap();
                break;
              case 'delete':
                onDelete();
                break;
            }
          },
        ),
        onTap: onTap,
      ),
    );
  }

  Color _getNotificationColor() {
    switch (notification.type) {
      case NotificationType.orderUpdate:
        return AppTheme.primaryColor;
      case NotificationType.promotion:
        return AppTheme.secondaryColor;
      case NotificationType.newBook:
        return AppTheme.accentColor;
      case NotificationType.reviewResponse:
        return AppTheme.warningColor;
      case NotificationType.general:
        return AppTheme.textSecondaryColor;
      case NotificationType.welcome:
        return AppTheme.primaryColor;
      case NotificationType.order:
        return AppTheme.primaryColor;
    }
  }

  IconData _getNotificationIcon() {
    switch (notification.type) {
      case NotificationType.orderUpdate:
        return Icons.shopping_bag;
      case NotificationType.promotion:
        return Icons.local_offer;
      case NotificationType.newBook:
        return Icons.book;
      case NotificationType.reviewResponse:
        return Icons.star;
      case NotificationType.general:
        return Icons.info;
      case NotificationType.welcome:
        return Icons.waving_hand;
      case NotificationType.order:
        return Icons.shopping_cart;
    }
  }

  String _formatDate(DateTime date) {
    final now = DateTime.now();
    final difference = now.difference(date);

    if (difference.inDays > 7) {
      return DateFormat('dd MMM yyyy', 'fr').format(date);
    } else if (difference.inDays > 0) {
      return 'Il y a ${difference.inDays} jour${difference.inDays > 1 ? 's' : ''}';
    } else if (difference.inHours > 0) {
      return 'Il y a ${difference.inHours} heure${difference.inHours > 1 ? 's' : ''}';
    } else if (difference.inMinutes > 0) {
      return 'Il y a ${difference.inMinutes} minute${difference.inMinutes > 1 ? 's' : ''}';
    } else {
      return 'À l\'instant';
    }
  }
}
