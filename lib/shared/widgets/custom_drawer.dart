import 'package:flutter/material.dart';

import '../../../core/data/mock_user.dart';
import '../../../core/theme/app_colors.dart';
import '../../features/cart/presentation/cart_screen.dart';
import '../../features/menu/presentation/menu_screen.dart';
import '../../features/notifications/presentation/notification_screen.dart';
import '../../features/onboarding/presentation/onboarding_screen.dart';
import '../../features/rewards/presentation/rewards_screen.dart';
import '../../features/settings/presentation/settings_screen.dart';
import '../../features/tracking/presentation/tracking_screen.dart';

class CustomDrawer extends StatelessWidget {
  const CustomDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      width: 300,
      backgroundColor: AppColors.background,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.horizontal(right: Radius.circular(28)),
      ),
      child: SafeArea(
        bottom: false,
        child: Column(
          children: <Widget>[
            _buildHeader(),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.symmetric(vertical: 16),
                children: <Widget>[
                  _buildDrawerItem(
                    context,
                    icon: Icons.home_rounded,
                    title: 'Accueil',
                    isActive: true,
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.restaurant_menu_rounded,
                    title: 'Notre Menu',
                    screen: const MenuScreen(),
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.shopping_bag_outlined,
                    title: 'Mon Panier',
                    screen: const CartScreen(),
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.card_giftcard_rounded,
                    title: 'Mes Récompenses',
                    screen: const RewardsScreen(),
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.receipt_long_rounded,
                    title: 'Mes Commandes',
                    screen: const TrackingScreen(),
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.notifications_none_rounded,
                    title: 'Notifications',
                    screen: const NotificationScreen(),
                  ),
                  _buildDrawerItem(
                    context,
                    icon: Icons.settings_outlined,
                    title: 'Paramètres',
                    screen: const SettingsScreen(),
                  ),
                ],
              ),
            ),
            _buildLogout(context),
          ],
        ),
      ),
    );
  }

  // --- EN-TÊTE DU MENU ---
  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
      decoration: const BoxDecoration(
        color: AppColors.darkBrown,
        borderRadius: BorderRadius.only(bottomRight: Radius.circular(30)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Container(
            width: 68,
            height: 68,
            decoration: BoxDecoration(
              color: AppColors.avatarBackground,
              shape: BoxShape.circle,
              border: Border.all(
                color: AppColors.surface.withValues(alpha: 0.5),
                width: 2,
              ),
            ),
            child: const Icon(
              Icons.person_rounded,
              size: 38,
              color: AppColors.darkBrown,
            ),
          ),
          const SizedBox(height: 16),
          Text(
            mockUser.fullName,
            maxLines: 2,
            style: const TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 21,
              fontWeight: FontWeight.bold,
              color: AppColors.textWhite,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            mockUser.email,
            style: TextStyle(
              fontFamily: 'Montserrat',
              fontSize: 11,
              color: AppColors.textWhite.withValues(alpha: 0.7),
            ),
          ),
        ],
      ),
    );
  }

  // --- LIENS DE NAVIGATION ---
  Widget _buildDrawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    Widget? screen,
    bool isActive = false,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        tileColor: isActive
            ? AppColors.darkBrown.withValues(alpha: 0.08)
            : null,
        leading: Icon(
          icon,
          color: isActive ? AppColors.darkBrown : AppColors.textSecondary,
        ),
        title: Text(
          title,
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
            color: isActive ? AppColors.darkBrown : AppColors.textPrimary,
          ),
        ),
        trailing: isActive
            ? Container(
                width: 6,
                height: 6,
                decoration: const BoxDecoration(
                  color: AppColors.darkBrown,
                  shape: BoxShape.circle,
                ),
              )
            : null,
        onTap: () {
          final NavigatorState navigator = Navigator.of(context);
          navigator.pop();
          if (screen != null) {
            navigator.push(MaterialPageRoute<void>(builder: (_) => screen));
          }
        },
      ),
    );
  }

  // --- DÉCONNEXION ---
  Widget _buildLogout(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 4, 12, 16),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
        leading: const Icon(Icons.logout_rounded, color: AppColors.badge),
        title: const Text(
          'Déconnexion',
          style: TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            fontWeight: FontWeight.bold,
            color: AppColors.badge,
          ),
        ),
        onTap: () => _confirmLogout(context),
      ),
    );
  }

  Future<void> _confirmLogout(BuildContext context) async {
    final bool? shouldLogout = await showDialog<bool>(
      context: context,
      builder: (BuildContext dialogContext) {
        return AlertDialog(
          title: const Text('Déconnexion'),
          content: const Text('Voulez-vous vraiment vous déconnecter ?'),
          actions: <Widget>[
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('Annuler'),
            ),
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, true),
              child: const Text('Se déconnecter'),
            ),
          ],
        );
      },
    );

    if (shouldLogout != true || !context.mounted) return;

    Navigator.of(context).pushAndRemoveUntil(
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const OnboardingScreen(),
      ),
      (Route<dynamic> route) => false,
    );
  }
}
