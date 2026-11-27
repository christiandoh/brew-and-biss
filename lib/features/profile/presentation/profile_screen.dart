import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/data/mock_user.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_bottom_nav.dart';
import '../../rewards/presentation/rewards_screen.dart';
import '../../settings/presentation/settings_screen.dart';
import '../../tracking/presentation/tracking_screen.dart';
import '../../auth/presentation/login_screen.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            children: <Widget>[
              const SizedBox(height: 10),
              _buildAppBar(context),
              const SizedBox(height: 30),
              _buildUserHeader(),
              const SizedBox(height: 30),
              _buildMenuList(context),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(currentIndex: 4),
    );
  }

  // --- APP BAR ---
  Widget _buildAppBar(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        const SizedBox(width: 40),
        const Text(
          'Mon Profil',
          style: TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        Container(
          decoration: const BoxDecoration(
            color: AppColors.surface,
            shape: BoxShape.circle,
          ),
          child: IconButton(
            tooltip: 'Paramètres',
            icon: const Icon(
              Icons.settings_outlined,
              color: AppColors.textPrimary,
              size: 22,
            ),
            onPressed: () => _openSettings(context),
          ),
        ),
      ],
    );
  }

  // --- EN-TÊTE UTILISATEUR ---
  Widget _buildUserHeader() {
    return Column(
      children: <Widget>[
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            color: AppColors.avatarBackground,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.surface, width: 3),
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.05),
                blurRadius: 10,
                offset: const Offset(0, 5),
              ),
            ],
          ),
          child: const Icon(
            Icons.person_rounded,
            size: 50,
            color: AppColors.darkBrown,
          ),
        ),
        const SizedBox(height: 16),
        Text(
          mockUser.fullName,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          mockUser.email,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: 'Montserrat',
            fontSize: 14,
            color: AppColors.textSecondary,
          ),
        ),
      ],
    );
  }

  // --- LISTE DES OPTIONS ---
  Widget _buildMenuList(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: <Widget>[
          _buildMenuItem(
            Icons.receipt_long_rounded,
            'Mes commandes',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => const TrackingScreen(),
              ),
            ),
          ),
          _buildDivider(),
          _buildMenuItem(Icons.location_on_outlined, 'Mes adresses'),
          _buildDivider(),
          _buildMenuItem(Icons.credit_card_rounded, 'Mes moyens de paiement'),
          _buildDivider(),
          _buildMenuItem(
            Icons.card_giftcard_rounded,
            'Mes récompenses',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute<void>(
                builder: (BuildContext context) => const RewardsScreen(),
              ),
            ),
          ),
          _buildDivider(),
          _buildMenuItem(Icons.help_outline_rounded, 'Aide & Support'),
          _buildDivider(),
          _buildMenuItem(
            Icons.settings_outlined,
            'Paramètres',
            onTap: () => _openSettings(context),
          ),
          _buildDivider(),
          _buildMenuItem(Icons.logout_rounded, 'Déconnexion',
          onTap: () => showDialog(
            context: context,
            builder: (BuildContext dialogContext) {
              return AlertDialog(
                title: const Text('Déconnexion'),
                content: const Text('Voulez-vous vraiment vous déconnecter ?'),
                actions: <Widget>[
                  TextButton(
                    onPressed: () => Navigator.pop(dialogContext),
                    child: const Text('Annuler'),
                  ),
                  TextButton(
                    onPressed: () {
                      // Logique de déconnexion ici
                      Navigator.pop(dialogContext); // Fermer le dialogue
                      // Rediriger vers l'écran de connexion ou d'accueil
                      Navigator.pushAndRemoveUntil(
                        context,
                        MaterialPageRoute(builder: (context) => const LoginScreen()),
                        (route) => false, // Supprime toutes les routes précédentes
                      );
                    },
                    child: const Text('Déconnexion'),
                  ),
                ],
              );
            },
          ),
          ),
        ],
      ),
    );
  }

  void _openSettings(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) => const SettingsScreen(),
      ),
    );
  }

  Widget _buildMenuItem(
    IconData icon,
    String title, {
    bool isLogout = false,
    VoidCallback? onTap,
  }) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
        child: Row(
          children: <Widget>[
            Icon(
              icon,
              color: isLogout ? AppColors.badge : AppColors.textPrimary,
              size: 22,
            ),
            const SizedBox(width: 16),
            Expanded(
              child: Text(
                title,
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 15,
                  fontWeight: FontWeight.w500,
                  color: isLogout ? AppColors.badge : AppColors.textPrimary,
                ),
              ),
            ),
            Icon(
              Icons.chevron_right_rounded,
              size: 22,
              color: isLogout ? AppColors.badge : AppColors.textSecondary,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDivider() {
    return const Divider(
      height: 1,
      thickness: 0.5,
      color: AppColors.divider,
      indent: 50,
    );
  }
}
