import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/data/mock_notifications.dart';
import '../../../core/theme/app_colors.dart';

class NotificationScreen extends StatefulWidget {
  const NotificationScreen({super.key});

  @override
  State<NotificationScreen> createState() => _NotificationScreenState();
}

class _NotificationScreenState extends State<NotificationScreen> {
  int get _unreadCount => mockNotifications
      .where(
        (AppNotification notification) =>
            notification.isUnread &&
            !readNotificationIds.contains(notification.id),
      )
      .length;

  @override
  void initState() {
    super.initState();
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  void _markAsRead(AppNotification notification) {
    if (!notification.isUnread ||
        readNotificationIds.contains(notification.id)) {
      return;
    }
    setState(() => readNotificationIds.add(notification.id));
    unreadNotificationsCount.value = _unreadCount;
  }

  void _markAllAsRead() {
    if (_unreadCount == 0) return;
    setState(() {
      readNotificationIds.addAll(
        mockNotifications
            .where((AppNotification notification) => notification.isUnread)
            .map((AppNotification notification) => notification.id),
      );
    });
    unreadNotificationsCount.value = 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: <Widget>[
            _buildAppBar(),
            Expanded(
              child: mockNotifications.isEmpty
                  ? _buildEmptyState()
                  : _buildNotificationList(),
            ),
          ],
        ),
      ),
    );
  }

  // --- APP BAR ---
  Widget _buildAppBar() {
    return SizedBox(
      height: 66,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Align(
            alignment: Alignment.centerLeft,
            child: Padding(
              padding: const EdgeInsets.only(left: 10),
              child: Container(
                decoration: const BoxDecoration(
                  color: AppColors.surface,
                  shape: BoxShape.circle,
                ),
                child: IconButton(
                  tooltip: 'Retour',
                  icon: const Icon(
                    Icons.arrow_back_ios_new_rounded,
                    size: 18,
                    color: AppColors.textPrimary,
                  ),
                  onPressed: () => Navigator.pop(context),
                ),
              ),
            ),
          ),
          const Text(
            'Notifications',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.textPrimary,
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Padding(
              padding: const EdgeInsets.only(right: 12),
              child: _unreadCount > 0
                  ? TextButton(
                      onPressed: _markAllAsRead,
                      style: TextButton.styleFrom(
                        foregroundColor: AppColors.accentOrange,
                        textStyle: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 12,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      child: const Text('Tout lire'),
                    )
                  : const SizedBox(width: 72),
            ),
          ),
        ],
      ),
    );
  }

  // --- LISTE DES NOTIFICATIONS ---
  Widget _buildNotificationList() {
    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
      children: <Widget>[
        Text(
          _unreadCount == 0 ? 'Tout est à jour.' : _unreadLabel,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 12,
            color: AppColors.textSecondary,
          ),
        ),
        const SizedBox(height: 16),
        ...mockNotifications.map(_buildNotificationTile),
      ],
    );
  }

  String get _unreadLabel {
    if (_unreadCount == 1) return '1 notification non lue';
    return '$_unreadCount notifications non lues';
  }

  Widget _buildNotificationTile(AppNotification notification) {
    final bool isUnread =
        notification.isUnread && !readNotificationIds.contains(notification.id);
    final Color tint = notification.type.tint;

    return GestureDetector(
      onTap: () => _markAsRead(notification),
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 180),
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(14),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isUnread
                ? AppColors.accentOrange.withValues(alpha: 0.22)
                : Colors.transparent,
          ),
          boxShadow: <BoxShadow>[
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 5),
            ),
          ],
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: tint.withValues(alpha: 0.12),
                shape: BoxShape.circle,
              ),
              child: Icon(notification.type.icon, color: tint, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: <Widget>[
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: Text(
                          notification.title,
                          style: TextStyle(
                            fontFamily: 'Montserrat',
                            fontSize: 14,
                            fontWeight: isUnread
                                ? FontWeight.bold
                                : FontWeight.w600,
                            color: AppColors.textPrimary,
                          ),
                        ),
                      ),
                      if (isUnread) ...<Widget>[
                        const SizedBox(width: 8),
                        Container(
                          width: 8,
                          height: 8,
                          margin: const EdgeInsets.only(top: 5),
                          decoration: const BoxDecoration(
                            color: AppColors.accentOrange,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ],
                    ],
                  ),
                  const SizedBox(height: 4),
                  Text(
                    notification.message,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 12,
                      height: 1.4,
                      color: AppColors.textSecondary,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    notification.timeLabel,
                    style: const TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 10,
                      fontWeight: FontWeight.w600,
                      color: AppColors.textSecondary,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.notifications_none_rounded,
            size: 46,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 12),
          Text(
            'Aucune notification pour le moment.',
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 13,
              color: AppColors.textSecondary,
            ),
          ),
        ],
      ),
    );
  }
}

extension on AppNotificationType {
  IconData get icon {
    return switch (this) {
      AppNotificationType.order => Icons.receipt_long_rounded,
      AppNotificationType.delivery => Icons.delivery_dining_rounded,
      AppNotificationType.promo => Icons.local_offer_rounded,
      AppNotificationType.reward => Icons.card_giftcard_rounded,
      AppNotificationType.system => Icons.info_outline_rounded,
    };
  }

  Color get tint {
    return switch (this) {
      AppNotificationType.order => AppColors.accentOrange,
      AppNotificationType.delivery => AppColors.darkBrown,
      AppNotificationType.promo => AppColors.star,
      AppNotificationType.reward => AppColors.accentOrange,
      AppNotificationType.system => AppColors.textSecondary,
    };
  }
}
