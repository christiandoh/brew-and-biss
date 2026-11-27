/// Formate un montant en francs CFA, sans décimales.
///
/// Exemple : `formatFcfa(2500)` → `2 500 FCFA`.
String formatFcfa(int amount) {
  final String digits = amount.abs().toString();
  final StringBuffer grouped = StringBuffer();

  for (int index = 0; index < digits.length; index++) {
    grouped.write(digits[index]);
    final int remaining = digits.length - index - 1;
    if (remaining > 0 && remaining % 3 == 0) {
      grouped.write(' ');
    }
  }

  final String sign = amount < 0 ? '-' : '';
  return '$sign$grouped FCFA';
}
