import 'package:dart_tefip/dart_tefip.dart';
import 'package:test/test.dart';

import '../../../../testing/mocks/shared/money_safety_mock.dart';

void main() {
  group('TefIPMoney.toChargeAmount', () {
    test('should return the amount without binary noise', () {
      expect(TefIPMoney.toChargeAmount(0.1 + 0.2, 'amount'), equals(0.3));
    });

    for (final value in kRefusedAmounts) {
      test('should throw ArgumentError for $value', () {
        expect(
          () => TefIPMoney.toChargeAmount(value, 'amount'),
          throwsArgumentError,
        );
      });
    }
  });
}
