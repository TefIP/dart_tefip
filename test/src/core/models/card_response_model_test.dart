import 'package:dart_tefip/dart_tefip.dart';
import 'package:test/test.dart';

import '../../../../testing/mocks/models/card_response_model_mock.dart';

void main() {
  group('CardResponseModel', () {
    group('fromJson', () {
      test('parses the completed payment example', () {
        final model = kCardResponseCompleted;

        expect(model.id, equals('0193a5b4-7c1e-7d2a-9f00-000000000001'));
        expect(model.referenceId, equals(kCardReferenceId));
        expect(model.type, equals(TefIPCardType.payment));
        expect(model.status, equals(TefIPCardStatus.completed));
        expect(model.description, equals('Mesa 12'));
        expect(model.amount, equals(60.0));
        expect(
          model.createdAt!.millisecondsSinceEpoch,
          equals(1763560000 * 1000),
        );
        expect(
          model.lastAttempt!.outcome,
          equals(TefIPCardAttemptOutcome.succeeded),
        );
        expect(model.lastAttempt!.message, isNull);
        expect(
          model.lastAttempt!.finishedAt!.millisecondsSinceEpoch,
          equals(1763560100 * 1000),
        );
      });

      test('parses the charge result', () {
        final charge = kCardResponseCompleted.result!.charge!;

        expect(charge.chargedTotal, equals(100.0));
        expect(charge.groupReferenceIds, equals(['PDV-0091', 'PDV-0092']));
        expect(charge.groupCardIds.length, equals(2));
        expect(charge.nsu, equals('123'));
        expect(charge.cAut, equals('456'));
        expect(charge.tPag, equals('03'));
        expect(charge.acquirer, equals('Getnet'));
        expect(charge.installments, equals(1));
        expect(charge.installmentType, equals(TefIPInstallmentType.single));
      });

      test('parses a pending order without attempt and result', () {
        final model = kCardResponsePending;

        expect(model.type, equals(TefIPCardType.printText));
        expect(model.status, equals(TefIPCardStatus.pending));
        expect(model.lastAttempt, isNull);
        expect(model.result, isNull);
        expect(model.description, isNull);
        expect(model.amount, isNull);
      });

      test('unrecognized type and status fall back to unknown', () {
        final model = CardResponseModel.fromJson({
          ...kCardResponsePendingJson,
          'type': 'brand_new_type',
          'status': 'brand_new',
        });

        expect(model.type, equals(TefIPCardType.unknown));
        expect(model.status, equals(TefIPCardStatus.unknown));
      });

      test('unrecognized attempt outcome falls back to unknown', () {
        final model = CardResponseModel.fromJson({
          ...kCardResponsePendingJson,
          'lastAttempt': {'attemptId': 'a1', 'outcome': 'brand_new'},
        });

        expect(
          model.lastAttempt!.outcome,
          equals(TefIPCardAttemptOutcome.unknown),
        );
      });

      test('parses ask answers', () {
        final model = CardResponseModel.fromJson(kCardResponseAskJson);

        expect(
          model.result!.answers,
          equals([
            const AnswerModel(id: 1, value: 'SIM', displayValue: 'SIM'),
          ]),
        );
      });

      test('parses the reversal result', () {
        final model = CardResponseModel.fromJson(kCardResponseReversalJson);

        expect(
          model.result!.reversal!.transactionReferenceId,
          equals('0193a5b4-7c1e-7d2a-9f00-0000000000a1'),
        );
        expect(model.result!.reversal!.alreadyReversed, isTrue);
      });

      test('parses resolvedExternally', () {
        final model = CardResponseModel.fromJson(kCardResponseResolvedJson);

        expect(model.result!.resolvedExternally, isTrue);
      });
    });
  });
}
