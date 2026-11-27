import 'package:flutter_test/flutter_test.dart';

import 'package:app/core/data/mock_products.dart';
import 'package:app/core/data/mock_user.dart';
import 'package:app/core/models/product.dart';
import 'package:app/core/utils/currency_formatter.dart';

void main() {
  test('la carte mock contient 20 produits uniques et valides', () {
    expect(mockProducts, hasLength(20));
    expect(
      mockProducts.map((Product product) => product.id).toSet(),
      hasLength(mockProducts.length),
    );
    expect(mockProducts.every((Product product) => product.price > 0), isTrue);
    expect(
      mockProducts.map((Product product) => product.category).toSet(),
      containsAll(ProductCategory.values),
    );
  });

  test('le profil mock contient les coordonnées attendues', () {
    expect(mockUser.fullName, 'Doh Lah Nundo Christian');
    expect(mockUser.email, 'christiandoh29@gmail.com');
  });

  test('le formatage du prix et de la note reste lisible', () {
    final Product product = mockProducts.firstWhere(
      (Product product) => product.id == 'cappuccino',
    );

    expect(product.formattedPrice, '2 500 FCFA');
    expect(product.formattedRating, '4.8 (1.2k)');
  });

  test('les montants sont groupés en FCFA', () {
    expect(formatFcfa(500), '500 FCFA');
    expect(formatFcfa(2500), '2 500 FCFA');
    expect(formatFcfa(12500), '12 500 FCFA');
    expect(formatFcfa(1000000), '1 000 000 FCFA');
  });
}
