import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../../../core/data/mock_products.dart';
import '../../../core/models/product.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/custom_bottom_nav.dart';
import '../../../shared/widgets/product_card.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key, this.initialCategory});

  final ProductCategory? initialCategory;

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  static const List<ProductCategory?> _filters = <ProductCategory?>[
    null,
    ProductCategory.cafe,
    ProductCategory.patisserie,
    ProductCategory.sandwich,
    ProductCategory.dessert,
    ProductCategory.boisson,
  ];

  ProductCategory? _selectedCategory;

  @override
  void initState() {
    super.initState();
    _selectedCategory = widget.initialCategory;
    SystemChrome.setSystemUIOverlayStyle(
      const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.dark,
      ),
    );
  }

  List<Product> get _filteredProducts {
    return mockProducts
        .where(
          (Product product) =>
              _selectedCategory == null ||
              product.category == _selectedCategory,
        )
        .toList(growable: false);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      extendBody: true,
      body: SafeArea(
        bottom: false,
        child: Column(
          children: <Widget>[
            _buildAppBar(),
            const SizedBox(height: 10),
            _buildFilters(),
            const SizedBox(height: 20),
            Expanded(
              child: _filteredProducts.isEmpty
                  ? _buildEmptyState()
                  : _buildProductGrid(),
            ),
          ],
        ),
      ),
      bottomNavigationBar: const CustomBottomNav(currentIndex: 1),
    );
  }

  // --- APP BAR ---
  Widget _buildAppBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: <Widget>[
          Container(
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
          const Text(
            'Menu',
            style: TextStyle(
              fontFamily: 'Playfair Display',
              fontSize: 24,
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
              tooltip: 'Rechercher',
              icon: const Icon(
                Icons.search_rounded,
                size: 22,
                color: AppColors.textPrimary,
              ),
              onPressed: () {},
            ),
          ),
        ],
      ),
    );
  }

  // --- FILTRES (CHIPS) ---
  Widget _buildFilters() {
    return SizedBox(
      height: 45,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        itemCount: _filters.length,
        itemBuilder: (BuildContext context, int index) {
          final ProductCategory? category = _filters[index];
          final bool isActive = _selectedCategory == category;

          return Padding(
            padding: const EdgeInsets.only(right: 12),
            child: GestureDetector(
              onTap: () => setState(() => _selectedCategory = category),
              behavior: HitTestBehavior.opaque,
              child: Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 24,
                  vertical: 12,
                ),
                decoration: BoxDecoration(
                  color: isActive
                      ? AppColors.darkBrown
                      : AppColors.surfaceMuted,
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Center(
                  child: Text(
                    category?.label ?? 'Tout',
                    style: TextStyle(
                      fontFamily: 'Montserrat',
                      fontSize: 14,
                      fontWeight: isActive ? FontWeight.bold : FontWeight.w500,
                      color: isActive
                          ? AppColors.textWhite
                          : AppColors.textPrimary,
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  // --- GRILLE DE PRODUITS ---
  Widget _buildProductGrid() {
    final List<Product> products = _filteredProducts;

    return GridView.builder(
      padding: const EdgeInsets.only(left: 20, right: 20, bottom: 100),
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

  Widget _buildEmptyState() {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Icon(
            Icons.local_cafe_outlined,
            size: 44,
            color: AppColors.textSecondary,
          ),
          SizedBox(height: 12),
          Text(
            'Aucun produit dans cette catégorie.',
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
