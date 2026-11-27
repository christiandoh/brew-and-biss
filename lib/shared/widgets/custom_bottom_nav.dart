import 'package:flutter/material.dart';

import '../../../core/theme/app_colors.dart';
import '../../features/cart/presentation/cart_screen.dart';
import '../../features/menu/presentation/menu_screen.dart';
import '../../features/profile/presentation/profile_screen.dart';
import '../../features/rewards/presentation/rewards_screen.dart';

class CustomBottomNav extends StatelessWidget {
  const CustomBottomNav({super.key, required this.currentIndex});

  final int currentIndex;

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(left: 20, right: 20, bottom: 20),
      height: 75,
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(35),
        boxShadow: <BoxShadow>[
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.08),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: <Widget>[
          _navItem(
            context,
            icon: Icons.home_outlined,
            activeIcon: Icons.home_rounded,
            label: 'Accueil',
            index: 0,
          ),
          _navItem(
            context,
            icon: Icons.restaurant_menu_rounded,
            activeIcon: Icons.restaurant_menu_rounded,
            label: 'Menu',
            index: 1,
          ),
          Transform.translate(
            offset: const Offset(0, -15),
            child: _cartButton(context),
          ),
          _navItem(
            context,
            icon: Icons.card_giftcard_outlined,
            activeIcon: Icons.card_giftcard_rounded,
            label: 'Récompenses',
            index: 3,
          ),
          _navItem(
            context,
            icon: Icons.person_outline_rounded,
            activeIcon: Icons.person_rounded,
            label: 'Profil',
            index: 4,
          ),
        ],
      ),
    );
  }

  Widget _navItem(
    BuildContext context, {
    required IconData icon,
    required IconData activeIcon,
    required String label,
    required int index,
  }) {
    final bool isActive = currentIndex == index;
    return Semantics(
      button: true,
      selected: isActive,
      label: label,
      child: GestureDetector(
        onTap: () => _navigateTo(context, index),
        behavior: HitTestBehavior.opaque,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: <Widget>[
            Icon(
              isActive ? activeIcon : icon,
              color: isActive ? AppColors.darkBrown : AppColors.textSecondary,
              size: 24,
            ),
            const SizedBox(height: 4),
            Text(
              label,
              style: TextStyle(
                fontFamily: 'Montserrat',
                fontSize: 10,
                fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                color: isActive ? AppColors.darkBrown : AppColors.textSecondary,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _cartButton(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Ouvrir le panier',
      child: GestureDetector(
        onTap: () => Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) => const CartScreen(),
          ),
        ),
        child: Container(
          width: 65,
          height: 65,
          decoration: BoxDecoration(
            color: AppColors.darkBrown,
            shape: BoxShape.circle,
            boxShadow: <BoxShadow>[
              BoxShadow(
                color: AppColors.darkBrown.withValues(alpha: 0.4),
                blurRadius: 15,
                offset: const Offset(0, 8),
              ),
            ],
          ),
          child: const Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: <Widget>[
              Icon(
                Icons.shopping_bag_rounded,
                color: AppColors.textWhite,
                size: 26,
              ),
              SizedBox(height: 2),
              Text(
                'Panier',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 10,
                  color: AppColors.textWhite,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _navigateTo(BuildContext context, int index) {
    if (index == currentIndex) return;
    switch (index) {
      case 0:
        Navigator.popUntil(context, (Route<dynamic> route) => route.isFirst);
        break;
      case 1:
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) => const MenuScreen(),
          ),
        );
        break;
      case 3:
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) => const RewardsScreen(),
          ),
        );
        break;
      case 4:
        Navigator.push(
          context,
          MaterialPageRoute<void>(
            builder: (BuildContext context) => const ProfileScreen(),
          ),
        );
        break;
    }
  }
}
