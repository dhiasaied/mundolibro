import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import '../models/notification_model.dart';

class NotificationService {
  static final NotificationService _instance = NotificationService._internal();
  factory NotificationService() => _instance;
  NotificationService._internal();

  List<AppNotification> _notifications = [];
  final String _notificationsKey = 'notifications';

  List<AppNotification> get notifications => List.from(_notifications);

  int get unreadCount => _notifications.where((n) => !n.isRead).length;

  Future<void> initializeNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final notificationsJson = prefs.getString(_notificationsKey);
    
    if (notificationsJson != null) {
      try {
        final List<dynamic> notificationsData = json.decode(notificationsJson);
        _notifications = notificationsData
            .map((notification) => AppNotification.fromJson(notification as Map<String, dynamic>))
            .toList();
      } catch (e) {
        _notifications = [];
      }
    } else {
      await _createSampleNotifications();
    }
  }

  Future<void> _createSampleNotifications() async {
    _notifications = [
      AppNotification(
        id: '1',
        title: 'Bienvenue sur MundoLibro !',
        message: 'Découvrez notre vaste collection de livres et trouvez votre prochaine lecture.',
        type: NotificationType.general,
        createdAt: DateTime.now().subtract(const Duration(days: 1)),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      AppNotification(
        id: '2',
        title: 'Nouveautés disponibles',
        message: 'Découvrez les derniers livres ajoutés à notre catalogue.',
        type: NotificationType.newBook,
        createdAt: DateTime.now().subtract(const Duration(hours: 6)),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      AppNotification(
        id: '3',
        title: 'Promotion spéciale',
        message: 'Profitez de -20% sur tous les livres de science-fiction jusqu\'à dimanche !',
        type: NotificationType.promotion,
        createdAt: DateTime.now().subtract(const Duration(hours: 2)),
        imageUrl: 'https://via.placeholder.com/150',
      ),
      AppNotification(
        id: '4',
        title: 'Commande confirmée',
        message: 'Votre commande #12345 a été confirmée et sera expédiée sous 24h.',
        type: NotificationType.orderUpdate,
        createdAt: DateTime.now().subtract(const Duration(minutes: 30)),
        imageUrl: 'https://via.placeholder.com/150',
      ),
    ];
    await _saveNotifications();
  }

  Future<void> _saveNotifications() async {
    final prefs = await SharedPreferences.getInstance();
    final notificationsJson = json.encode(_notifications.map((n) => n.toJson()).toList());
    await prefs.setString(_notificationsKey, notificationsJson);
  }

  Future<void> addNotification(AppNotification notification) async {
    _notifications.insert(0, notification);
    await _saveNotifications();
  }

  Future<void> markAsRead(String notificationId) async {
    final index = _notifications.indexWhere((n) => n.id == notificationId);
    if (index != -1) {
      _notifications[index] = _notifications[index].copyWith(isRead: true);
      await _saveNotifications();
    }
  }

  Future<void> markAllAsRead() async {
    _notifications = _notifications.map((n) => n.copyWith(isRead: true)).toList();
    await _saveNotifications();
  }

  Future<void> deleteNotification(String notificationId) async {
    _notifications.removeWhere((n) => n.id == notificationId);
    await _saveNotifications();
  }

  Future<void> clearAllNotifications() async {
    _notifications.clear();
    await _saveNotifications();
  }

  List<AppNotification> getNotificationsByType(NotificationType type) {
    return _notifications.where((n) => n.type == type).toList();
  }

  List<AppNotification> getUnreadNotifications() {
    return _notifications.where((n) => !n.isRead).toList();
  }

  Future<void> createOrderNotification(String orderId, String status) async {
    final notification = AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Mise à jour de commande',
      message: 'Votre commande #$orderId est maintenant $status.',
      type: NotificationType.orderUpdate,
      createdAt: DateTime.now(),
      data: {'orderId': orderId, 'status': status},
    );
    await addNotification(notification);
  }

  Future<void> createPromotionNotification(String title, String message) async {
    final notification = AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: title,
      message: message,
      type: NotificationType.promotion,
      createdAt: DateTime.now(),
    );
    await addNotification(notification);
  }

  Future<void> createNewBookNotification(String bookTitle) async {
    final notification = AppNotification(
      id: DateTime.now().millisecondsSinceEpoch.toString(),
      title: 'Nouveau livre disponible',
      message: '$bookTitle vient d\'être ajouté à notre catalogue !',
      type: NotificationType.newBook,
      createdAt: DateTime.now(),
    );
    await addNotification(notification);
  }
}
