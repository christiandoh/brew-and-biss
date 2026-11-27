import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/data/mock_notifications.dart';
import '../../../core/data/mock_products.dart';
import '../../../core/models/product.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_bottom_nav.dart';
import '../../../shared/widgets/custom_drawer.dart';
import '../../../shared/widgets/product_card.dart';
import '../../cart/presentation/cart_screen.dart';
import '../../menu/presentation/menu_screen.dart';
import '../../notifications/presentation/notification_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  static const int _cartItemCount = 2;
  static final GlobalKey<ScaffoldState> _scaffoldKey =
      GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );

    return Scaffold(
      key: _scaffoldKey,
      drawer: const CustomDrawer(),
      backgroundColor: AppColors.background,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: <Widget>[
              const SizedBox(height: 10),
              _buildAppBar(context),
              const SizedBox(height: 20),
              _buildSearchBar(),
              const SizedBox(height: 24),
              _buildPromoBanner(context),
              const SizedBox(height: 24),
              _buildCategories(context),
              const SizedBox(height: 24),
              _buildSectionHeader(
                context,
                title: 'Nos Produits',
                onSeeAll: () => _openMenu(context),
              ),
              const SizedBox(height: 16),
              _buildProductGrid(context),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(currentIndex: 0),
    );
  }

  void _openMenu(BuildContext context, {ProductCategory? category}) {
    Navigator.push(
      context,
      MaterialPageRoute<void>(
        builder: (BuildContext context) =>
            MenuScreen(initialCategory: category),
      ),
    );
  }

  // --- APP BAR PERSONNALISÉE ---
  Widget _buildAppBar(BuildContext context) {
    return SizedBox(
      height: 66,
      child: Stack(
        alignment: Alignment.center,
        children: <Widget>[
          Align(
            alignment: Alignment.centerLeft,
            child: Semantics(
              button: true,
              label: 'Ouvrir le menu',
              child: GestureDetector(
                onTap: () => _scaffoldKey.currentState?.openDrawer(),
                behavior: HitTestBehavior.opaque,
                child: const Padding(
                  padding: EdgeInsets.all(8),
                  child: Icon(
                    Icons.menu_rounded,
                    color: AppColors.textPrimary,
                    size: 28,
                  ),
                ),
              ),
            ),
          ),
          GestureDetector(
            onTap: () {
              _scaffoldKey.currentState?.openDrawer(); // 👈 Ouvre le menu
            },
            behavior: HitTestBehavior.opaque,
            child: const Column(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Icon(
                  Icons.coffee_rounded,
                  color: AppColors.darkBrown,
                  size: 22,
                ),
                Text(
                  'Brew & Bliss',
                  style: TextStyle(
                    fontFamily: 'Playfair Display',
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: AppColors.textPrimary,
                  ),
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: <Widget>[
                    SizedBox(
                      width: 15,
                      height: 1,
                      child: ColoredBox(color: AppColors.textSecondary),
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 4),
                      child: Text(
                        'COFFEE HOUSE',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 8,
                          letterSpacing: 2,
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    SizedBox(
                      width: 15,
                      height: 1,
                      child: ColoredBox(color: AppColors.textSecondary),
                    ),
                  ],
                ),
              ],
            ),
          ),
          Align(
            alignment: Alignment.centerRight,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                _HeaderAction(
                  icon: Icons.shopping_bag_outlined,
                  badge: '$_cartItemCount',
                  semanticLabel: 'Panier',
                  onTap: () => Navigator.push(
                    context,
                    MaterialPageRoute<void>(
                      builder: (BuildContext context) => const CartScreen(),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                ValueListenableBuilder<int>(
                  valueListenable: unreadNotificationsCount,
                  builder:
                      (BuildContext context, int unreadCount, Widget? child) {
                        return _HeaderAction(
                          icon: Icons.notifications_none_rounded,
                          badge: unreadCount > 0 ? '$unreadCount' : null,
                          semanticLabel: 'Notifications',
                          onTap: () => Navigator.push(
                            context,
                            MaterialPageRoute<void>(
                              builder: (BuildContext context) =>
                                  const NotificationScreen(),
                            ),
                          ),
                        );
                      },
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // --- BARRE DE RECHERCHE ---
  Widget _buildSearchBar() {
    return Row(
      children: <Widget>[
        Expanded(
          child: Container(
            height: 50,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(25),
            ),
            child: const TextField(
              decoration: InputDecoration(
                hintText: 'Rechercher un café...',
                hintStyle: TextStyle(
                  fontFamily: 'Montserrat',
                  color: AppColors.textSecondary,
                  fontSize: 14,
                ),
                prefixIcon: Icon(
                  Icons.search_rounded,
                  color: AppColors.textSecondary,
                ),
                border: InputBorder.none,
                contentPadding: EdgeInsets.symmetric(vertical: 15),
              ),
            ),
          ),
        ),
        const SizedBox(width: 12),
        Container(
          height: 50,
          width: 50,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Icon(Icons.tune_rounded, color: AppColors.textPrimary),
        ),
      ],
    );
  }

  // --- BANNIÈRE PROMOTIONNELLE FULL-BLEED ---
  Widget _buildPromoBanner(BuildContext context) {
    return Semantics(
      button: true,
      label: 'Découvrir la carte',
      child: GestureDetector(
        onTap: () => _openMenu(context),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(24),
          child: SizedBox(
            width: double.infinity,
            height: 210,
            child: Stack(
              fit: StackFit.expand,
              children: <Widget>[
                // L'image prend toute la carte.
                Image.asset(
                  'assets/images/splash_bg.png',
                  fit: BoxFit.cover,
                  alignment: Alignment.bottomCenter,
                ),
                // Voile horizontal pour la lisibilité du texte.
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.centerLeft,
                      end: Alignment.centerRight,
                      colors: <Color>[
                        AppColors.cardBrown.withValues(alpha: 0.96),
                        AppColors.cardBrown.withValues(alpha: 0.62),
                        Colors.transparent,
                      ],
                      stops: const <double>[0.0, 0.55, 0.9],
                    ),
                  ),
                ),
                // Voile vertical pour détacher le CTA du bas.
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: <Color>[
                        Colors.transparent,
                        AppColors.cardBrown.withValues(alpha: 0.32),
                      ],
                      stops: const <double>[0.55, 1.0],
                    ),
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      const Text(
                        'Good Coffee',
                        style: TextStyle(
                          fontFamily: 'Great Vibes',
                          fontSize: 28,
                          color: AppColors.textWhite,
                        ),
                      ),
                      const Text(
                        'Good Vibes',
                        style: TextStyle(
                          fontFamily: 'Playfair Display',
                          fontSize: 26,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textWhite,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(height: 6),
                      const Text(
                        'Frais et délicieux,\nchaque jour.',
                        style: TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 11,
                          color: Colors.white70,
                          height: 1.4,
                        ),
                      ),
                      const Spacer(),
                      Container(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 16,
                          vertical: 9,
                        ),
                        decoration: BoxDecoration(
                          color: AppColors.accentOrange,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Row(
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              'Commander maintenant',
                              style: TextStyle(
                                fontFamily: 'Montserrat',
                                fontSize: 11,
                                color: AppColors.textWhite,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(width: 4),
                            Icon(
                              Icons.arrow_forward_rounded,
                              color: AppColors.textWhite,
                              size: 14,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // --- CATÉGORIES ---
  Widget _buildCategories(BuildContext context) {
    const List<({IconData icon, String label, ProductCategory? category})>
    categories = <({IconData icon, String label, ProductCategory? category})>[
      (
        icon: Icons.local_cafe_outlined,
        label: 'Café',
        category: ProductCategory.cafe,
      ),
      (
        icon: Icons.bakery_dining_outlined,
        label: 'Pâtisseries',
        category: ProductCategory.patisserie,
      ),
      (
        icon: Icons.lunch_dining_outlined,
        label: 'Sandwichs',
        category: ProductCategory.sandwich,
      ),
      (
        icon: Icons.icecream_outlined,
        label: 'Desserts',
        category: ProductCategory.dessert,
      ),
      (
        icon: Icons.local_drink_outlined,
        label: 'Boissons',
        category: ProductCategory.boisson,
      ),
    ];

    return SizedBox(
      height: 85,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: categories.length,
        separatorBuilder: (BuildContext context, int index) =>
            const SizedBox(width: 16),
        itemBuilder: (BuildContext context, int index) {
          final ({IconData icon, String label, ProductCategory? category})
          category = categories[index];
          final bool isActive = index == 0;

          return GestureDetector(
            onTap: () => _openMenu(context, category: category.category),
            behavior: HitTestBehavior.opaque,
            child: Column(
              children: <Widget>[
                Container(
                  width: 55,
                  height: 55,
                  decoration: BoxDecoration(
                    color: isActive ? AppColors.darkBrown : AppColors.surface,
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    category.icon,
                    color: isActive
                        ? AppColors.textWhite
                        : AppColors.textPrimary,
                  ),
                ),
                const SizedBox(height: 8),
                Text(
                  category.label,
                  style: TextStyle(
                    fontFamily: 'Montserrat',
                    fontSize: 12,
                    fontWeight: isActive ? FontWeight.bold : FontWeight.normal,
                    color: isActive
                        ? AppColors.darkBrown
                        : AppColors.textSecondary,
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  // --- EN-TÊTE DE SECTION ---
  Widget _buildSectionHeader(
    BuildContext context, {
    required String title,
    required VoidCallback onSeeAll,
  }) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: <Widget>[
        Text(
          title,
          style: const TextStyle(
            fontFamily: 'Playfair Display',
            fontSize: 20,
            fontWeight: FontWeight.bold,
            color: AppColors.textPrimary,
          ),
        ),
        GestureDetector(
          onTap: onSeeAll,
          behavior: HitTestBehavior.opaque,
          child: const Row(
            children: <Widget>[
              Text(
                'Voir tout',
                style: TextStyle(
                  fontFamily: 'Montserrat',
                  fontSize: 12,
                  color: AppColors.textSecondary,
                ),
              ),
              Icon(
                Icons.arrow_forward_ios_rounded,
                size: 12,
                color: AppColors.textSecondary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  // --- GRILLE DE PRODUITS ---
  Widget _buildProductGrid(BuildContext context) {
    final List<Product> products = mockProducts
        .where((Product product) => mockFeaturedProductIds.contains(product.id))
        .toList(growable: false);

    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 16,
        mainAxisSpacing: 16,
        childAspectRatio: 0.75,
      ),
      itemCount: products.length,
      itemBuilder: (BuildContext context, int index) {
        return ProductCard(product: products[index]);
      },
    );
  }
}

class _HeaderAction extends StatelessWidget {
  const _HeaderAction({
    required this.icon,
    required this.badge,
    required this.semanticLabel,
    required this.onTap,
  });

  final IconData icon;
  final String? badge;
  final String semanticLabel;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      button: true,
      label: semanticLabel,
      child: GestureDetector(
        onTap: onTap,
        behavior: HitTestBehavior.opaque,
        child: Stack(
          clipBehavior: Clip.none,
          children: <Widget>[
            Container(
              width: 42,
              height: 42,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
              ),
              child: Icon(icon, color: AppColors.textPrimary, size: 22),
            ),
            Positioned(
              right: -3,
              top: -3,
              child: badge == null
                  ? const SizedBox.shrink()
                  : Container(
                      constraints: const BoxConstraints(minWidth: 17),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 2,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.badge,
                        borderRadius: BorderRadius.circular(9),
                        border: Border.all(
                          color: AppColors.background,
                          width: 1.5,
                        ),
                      ),
                      child: Text(
                        badge!,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontFamily: 'Montserrat',
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: AppColors.textWhite,
                          height: 1,
                        ),
                      ),
                    ),
            ),
          ],
        ),
      ),
    );
  }
}
