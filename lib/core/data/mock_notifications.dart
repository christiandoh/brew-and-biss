import 'package:flutter/foundation.dart';

enum AppNotificationType { order, delivery, promo, reward, system }

class AppNotification {
  const AppNotification({
    required this.id,
    required this.title,
    required this.message,
    required this.timeLabel,
    required this.type,
    this.isUnread = false,
  });

  final String id;
  final String title;
  final String message;
  final String timeLabel;
  final AppNotificationType type;
  final bool isUnread;
}

const List<AppNotification> mockNotifications = <AppNotification>[
  AppNotification(
    id: 'notif-order-confirmed',
    title: 'Commande confirmée',
    message:
        'Votre commande #BB-2481 est bien reçue. Elle sera prête dans quelques minutes.',
    timeLabel: 'Il y a 5 min',
    type: AppNotificationType.order,
    isUnread: true,
  ),
  AppNotification(
    id: 'notif-delivery-on-way',
    title: 'Votre commande est en route',
    message: 'Le livreur est à 10 minutes de chez vous.',
    timeLabel: 'Il y a 20 min',
    type: AppNotificationType.delivery,
    isUnread: true,
  ),
  AppNotification(
    id: 'notif-promo-cappuccino',
    title: 'Good Coffee, Good Vibes',
    message: '-20% sur tous les cappuccinos jusqu\'à 18h.',
    timeLabel: 'Il y a 2 h',
    type: AppNotificationType.promo,
    isUnread: true,
  ),
  AppNotification(
    id: 'notif-reward-points',
    title: '50 points offerts',
    message: 'Votre fidélité est récompensée. Merci pour votre confiance !',
    timeLabel: 'Hier',
    type: AppNotificationType.reward,
  ),
  AppNotification(
    id: 'notif-address',
    title: 'Nouvelle adresse disponible',
    message: 'Ajoutez votre adresse de bureau pour commander plus vite.',
    timeLabel: 'Hier',
    type: AppNotificationType.system,
  ),
];

/// Badge partagé entre l'accueil et l'écran Notifications.
final Set<String> readNotificationIds = <String>{};

final ValueNotifier<int> unreadNotificationsCount = ValueNotifier<int>(
  mockNotifications
      .where((AppNotification notification) => notification.isUnread)
      .length,
);
