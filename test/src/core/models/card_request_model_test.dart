import 'package:dart_tefip/dart_tefip.dart';
import 'package:test/test.dart';

import '../../../../testing/mocks/models/ask_form_request_model_mock.dart';
import '../../../../testing/mocks/models/ask_single_question_request_model_mock.dart';
import '../../../../testing/mocks/models/card_request_model_mock.dart';
import '../../../../testing/mocks/models/display_image_request_model_mock.dart';
import '../../../../testing/mocks/models/display_text_request_model_mock.dart';
import '../../../../testing/mocks/models/notification_request_model_mock.dart';

void main() {
  group('CardRequestModel', () {
    group('payment', () {
      test('serializes the payment example', () {
        expect(
          kCardPaymentRequest.toJson(),
          equals({
            'referenceId': 'PDV-PAG-002',
            'type': 'payment',
            'description': 'Pedido 42',
            'payload': {
              'amount': 150.0,
              'tPag': '03',
              'installments': 3,
              'installmentType': 'seller',
            },
          }),
        );
      });

      test('omits tPag and description when absent', () {
        expect(
          kCardPaymentRequestWithoutTPag.toJson(),
          equals({
            'referenceId': 'PDV-PAG-001',
            'type': 'payment',
            'payload': {
              'amount': 60.0,
              'installments': 1,
              'installmentType': 'single',
            },
          }),
        );
      });

      test('throws ArgumentError for installments without tPag', () {
        expect(
          () => CardRequestModel.payment(
            referenceId: 'PDV-PAG-003',
            payload: const CardPaymentPayloadModel(
              amount: 100.0,
              installments: 2,
              installmentType: TefIPInstallmentType.buyer,
            ),
          ),
          throwsArgumentError,
        );
      });

      test('keeps its details when the caller map changes', () {
        final details = kBuildCardPaymentDetails();
        final request = CardRequestModel.payment(
          referenceId: 'PDV-PAG-001',
          payload: CardPaymentPayloadModel(amount: 60.0, details: details),
        );

        (details['order'] as Map<String, dynamic>)['number'] = 43;
        details['extra'] = true;

        expect(
          request.toJson()['payload']['details'],
          equals(kCardPaymentDetails),
        );
      });
    });

    group('reversal', () {
      test('reversalByCard sends only cardReferenceId', () {
        expect(
          kCardReversalByCardRequest.toJson(),
          equals({
            'referenceId': 'PDV-EST-001',
            'type': 'reversal',
            'payload': {'cardReferenceId': 'PDV-PAG-001'},
          }),
        );
      });

      test('reversalByTransaction sends only transactionReferenceId', () {
        final request = CardRequestModel.reversalByTransaction(
          referenceId: 'PDV-EST-002',
          transactionReferenceId: 'PDV-0091',
        );

        expect(
          request.toJson()['payload'],
          equals({'transactionReferenceId': 'PDV-0091'}),
        );
        expect(request.toJson()['type'], equals('reversal'));
      });
    });

    group('print', () {
      test('printText sends the content list', () {
        final json = CardRequestModel.printText(
          referenceId: 'PDV-IMP-001',
          content: kCardPrintTextContent,
        ).toJson();

        expect(json['type'], equals('print_text'));
        expect(json['payload'], equals({'content': kCardPrintTextContent}));
      });

      test('printText keeps its content when the caller list changes', () {
        final content = kBuildCardPrintTextContent();
        final request = CardRequestModel.printText(
          referenceId: 'PDV-IMP-001',
          content: content,
        );

        (content.first['line'] as Map<String, dynamic>)['content'] = 'OUTRO';
        content.add({'line': <String, dynamic>{}});

        expect(
          request.toJson()['payload'],
          equals({'content': kCardPrintTextContent}),
        );
      });

      test('printImage sends the base64 image', () {
        final json = CardRequestModel.printImage(
          referenceId: 'PDV-IMP-002',
          image: 'iVBORw0KGgo=',
        ).toJson();

        expect(json['type'], equals('print_image'));
        expect(json['payload'], equals({'image': 'iVBORw0KGgo='}));
      });

      test('printXml sends the xml', () {
        final json = CardRequestModel.printXml(
          referenceId: 'PDV-IMP-003',
          xml: '<NFe/>',
        ).toJson();

        expect(json['type'], equals('print_xml'));
        expect(json['payload'], equals({'xml': '<NFe/>'}));
      });

      test('printAcbr sends the content', () {
        final json = CardRequestModel.printAcbr(
          referenceId: 'PDV-IMP-004',
          content: '</ce>CUPOM',
        ).toJson();

        expect(json['type'], equals('print_acbr'));
        expect(json['payload'], equals({'content': '</ce>CUPOM'}));
      });
    });

    group('reused payloads', () {
      test('ask sends the single question body', () {
        final json = CardRequestModel.ask(
          referenceId: 'PDV-ASK-001',
          payload: kAskSingleQuestionRequest,
        ).toJson();

        expect(json['type'], equals('ask'));
        expect(json['payload'], equals(kAskSingleQuestionRequest.toJson()));
      });

      test('askForm sends the form body', () {
        final json = CardRequestModel.askForm(
          referenceId: 'PDV-ASK-002',
          payload: kAskFormRequest,
        ).toJson();

        expect(json['type'], equals('ask_form'));
        expect(json['payload'], equals(kAskFormRequest.toJson()));
      });

      test('notification sends the notification body', () {
        final json = CardRequestModel.notification(
          referenceId: 'PDV-NOT-001',
          payload: kNotificationRequest,
        ).toJson();

        expect(json['type'], equals('notification'));
        expect(json['payload'], equals(kNotificationRequest.toJson()));
      });

      test('displayText sends the display text body', () {
        final json = CardRequestModel.displayText(
          referenceId: 'PDV-DSP-001',
          payload: kDisplayTextRequest,
        ).toJson();

        expect(json['type'], equals('display_text'));
        expect(json['payload'], equals(kDisplayTextRequest.toJson()));
      });

      test('displayText keeps its content when the caller list changes', () {
        final content = kBuildCardPrintTextContent();
        final request = CardRequestModel.displayText(
          referenceId: 'PDV-DSP-001',
          payload: DisplayTextRequestModel(
            content: content,
            backgroundColor: 'white',
          ),
        );

        (content.first['line'] as Map<String, dynamic>)['content'] = 'OUTRO';
        content.add({'line': <String, dynamic>{}});

        expect(
          request.toJson()['payload']['content'],
          equals(kCardPrintTextContent),
        );
      });

      test('displayImage sends the display image body', () {
        final json = CardRequestModel.displayImage(
          referenceId: 'PDV-DSP-002',
          payload: kDisplayImageUrlRequest,
        ).toJson();

        expect(json['type'], equals('display_image'));
        expect(
          json['payload'],
          equals({'image': kDisplayImageUrl, 'showCloseButton': true}),
        );
      });
    });
  });

  group('TefIPCardPaymentType', () {
    test('holds only the codes accepted by /card', () {
      expect(
        TefIPCardPaymentType.values.map((type) => type.tPag),
        equals(['03', '04', '10', '11', '13', '17']),
      );
    });
  });
}
