/// BRL amount rules shared with the TEF IP terminal.
abstract final class TefIPMoney {
  static const double _largestAmount = 1e15;
  static const int _halfCent = 500000;

  /// Rounds to two decimals following ABNT NBR 5891 (an exact half goes to the
  /// even cent), the same rule the terminal applies to the sale summary.
  static double roundAbnt(double value) {
    final (cents, rest) = _splitCents(value, 'value');
    final roundsUp = rest > _halfCent || (rest == _halfCent && cents.isOdd);
    final rounded = (roundsUp ? cents + 1 : cents) / 100;
    return value < 0 && rounded != 0 ? -rounded : rounded;
  }

  /// Accepts an amount to be charged only when it is positive and has at most
  /// two decimals. Throws [ArgumentError] otherwise.
  static double toChargeAmount(double value, String name) {
    final (cents, rest) = _splitCents(value, name);
    if (value > 0 && cents > 0 && rest == 0) return cents / 100;
    throw ArgumentError.value(
      value,
      name,
      'must be a positive BRL amount with at most 2 decimals',
    );
  }

  static (int, int) _splitCents(double value, String name) {
    if (!value.isFinite || value.abs() >= _largestAmount) {
      throw ArgumentError.value(value, name, 'must be a finite BRL amount');
    }
    final parts = value.abs().toStringAsFixed(8).split('.');
    final cents = int.parse('${parts[0]}${parts[1].substring(0, 2)}');
    return (cents, int.parse(parts[1].substring(2)));
  }
}
