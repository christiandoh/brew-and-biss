import '../utils/currency_formatter.dart';

/// Catégories proposées par la carte Brew & Bliss.
enum ProductCategory {
  cafe('Café'),
  patisserie('Pâtisseries'),
  sandwich('Sandwichs'),
  dessert('Desserts'),
  boisson('Boissons');

  const ProductCategory(this.label);

  final String label;
}

/// Produit de la carte. Immuable : la carte est une donnée de présentation.
class Product {
  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    required this.rating,
    required this.reviewCount,
    required this.imageUrl,
    required this.category,
  });

  final String id;
  final String name;
  final String description;
  final int price;
  final double rating;
  final int reviewCount;
  final String imageUrl;
  final ProductCategory category;

  String get formattedPrice => formatFcfa(price);

  String get formattedRating {
    final String ratingLabel = rating.toStringAsFixed(1);
    if (reviewCount >= 1000) {
      return '$ratingLabel (${(reviewCount / 1000).toStringAsFixed(1)}k)';
    }
    return '$ratingLabel ($reviewCount)';
  }
}
