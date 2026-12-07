import 'package:dart_tefip/dart_tefip.dart';
import 'package:dart_tefip/src/instance/card/tef_ip_card.dart';
import 'package:dart_tefip/src/instance/sale/tef_ip_sale_addition.dart';
import 'package:dart_tefip/src/instance/sale/tef_ip_sale_discount.dart';
import 'package:dart_tefip/src/instance/sale/tef_ip_sale_item.dart';
import 'package:dart_tefip/src/instance/sale/tef_ip_sale_payment.dart';
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

import '../../../../testing/mocks/networking/tef_ip_networking_client_test.dart';

void main() {
  late MockHttpClient kHttpClient;

  setUp(() => kHttpClient = MockHttpClient());
  tearDown(() => verifyZeroInteractions(kHttpClient));

  group('sale entry ids', () {
    for (final id in ['clear', '', 'a b', 'a/b']) {
      test('should refuse the id "$id" on every sale entry', () async {
        final calls = [
          TefIPSaleItem().delete(itemId: id, client: kHttpClient),
          TefIPSaleItem().cancel(itemId: id, client: kHttpClient),
          TefIPSalePayment().delete(paymentId: id, client: kHttpClient),
          TefIPSaleDiscount().delete(discountId: id, client: kHttpClient),
          TefIPSaleAddition().delete(additionId: id, client: kHttpClient),
        ];
        for (final call in calls) {
          await expectLater(call, throwsArgumentError);
        }
      });
    }
  });

  group('card', () {
    for (final referenceId in ['', '.', '..']) {
      test('should refuse the referenceId "$referenceId"', () async {
        await expectLater(
          TefIPCard().get(referenceId: referenceId, client: kHttpClient),
          throwsArgumentError,
        );
      });
    }

    test('should refuse a payment amount with more than two decimals', () {
      expect(
        () => CardRequestModel.payment(
          referenceId: 'P1',
          payload: const CardPaymentPayloadModel(amount: 1.005),
        ),
        throwsArgumentError,
      );
    });
  });
}
