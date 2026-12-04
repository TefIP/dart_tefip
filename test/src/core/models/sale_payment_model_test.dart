import 'package:dart_tefip/src/core/enums/tef_ip_sale_payment_type.dart';
import 'package:dart_tefip/src/core/models/sale_payment/sale_payment_model.dart';
import 'package:test/test.dart';

void main() {
  group('SalePaymentModel', () {
    group('fromJson', () {
      test('reads tPag field into type', () {
        final model = SalePaymentModel.fromJson({
          'id': 'PGTO-001',
          'tPag': '03',
          'value': 50.0,
        });

        expect(model.type, equals(TefIPSalePaymentType.credit));
      });

      test('type defaults to unknown when tPag is absent', () {
        final model = SalePaymentModel.fromJson({
          'id': 'PGTO-001',
          'value': 20.0,
        });

        expect(model.type, equals(TefIPSalePaymentType.unknown));
      });

      test('full model is parsed correctly', () {
        final model = SalePaymentModel.fromJson({
          'id': 'PGTO-001',
          'tPag': '17',
          'description': 'PIX payment',
          'value': 99.9,
          'additionalInfo': 'extra info',
        });

        expect(model.id, equals('PGTO-001'));
        expect(model.type, equals(TefIPSalePaymentType.pix));
        expect(model.description, equals('PIX payment'));
        expect(model.value, equals(99.9));
        expect(model.additionalInfo, equals('extra info'));
      });

      test('optional fields default to null', () {
        final model = SalePaymentModel.fromJson({
          'id': 'PGTO-001',
          'value': 10.0,
        });

        expect(model.description, isNull);
        expect(model.additionalInfo, isNull);
      });
    });

    group('toJson', () {
      test('type is serialized as "tPag" key', () {
        const model = SalePaymentModel(
          id: 'PGTO-001',
          type: TefIPSalePaymentType.debit,
          value: 30.0,
        );
        final json = model.toJson();

        expect(json.containsKey('tPag'), isTrue);
        expect(json['tPag'], equals('04'));
        expect(json.containsKey('type'), isFalse);
      });

      test('voucher types are serialized with their tPag codes', () {
        const food = SalePaymentModel(
          type: TefIPSalePaymentType.voucherFood,
          value: 10.0,
        );
        const meal = SalePaymentModel(
          type: TefIPSalePaymentType.voucherMeal,
          value: 10.0,
        );
        const fuel = SalePaymentModel(
          type: TefIPSalePaymentType.voucherFuel,
          value: 10.0,
        );

        expect(food.toJson()['tPag'], equals('10'));
        expect(meal.toJson()['tPag'], equals('11'));
        expect(fuel.toJson()['tPag'], equals('13'));
      });

      test('round-trip fromJson → toJson preserves tPag', () {
        final original = {'id': 'PGTO-001', 'tPag': '01', 'value': 15.0};
        final model = SalePaymentModel.fromJson(original);
        final json = model.toJson();

        expect(json['tPag'], equals('01'));
      });
    });

    group('equality', () {
      test('two identical models are equal', () {
        const a = SalePaymentModel(id: 'P1', value: 10.0);
        const b = SalePaymentModel(id: 'P1', value: 10.0);
        expect(a, equals(b));
      });

      test('models with different values are not equal', () {
        const a = SalePaymentModel(id: 'P1', value: 10.0);
        const b = SalePaymentModel(id: 'P1', value: 20.0);
        expect(a, isNot(equals(b)));
      });
    });
  });
}
