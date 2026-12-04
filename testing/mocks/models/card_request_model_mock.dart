import 'package:dart_tefip/dart_tefip.dart';

final kCardPaymentRequest = CardRequestModel.payment(
  referenceId: 'PDV-PAG-002',
  description: 'Pedido 42',
  payload: const CardPaymentPayloadModel(
    amount: 150.0,
    type: TefIPCardPaymentType.credit,
    installments: 3,
    installmentType: TefIPInstallmentType.seller,
  ),
);

final kCardPaymentRequestWithoutTPag = CardRequestModel.payment(
  referenceId: 'PDV-PAG-001',
  payload: const CardPaymentPayloadModel(amount: 60.0),
);

final kCardReversalByCardRequest = CardRequestModel.reversalByCard(
  referenceId: 'PDV-EST-001',
  cardReferenceId: 'PDV-PAG-001',
);

final kCardPrintTextContent = <Map<String, dynamic>>[
  {
    'line': {'content': 'CUPOM'},
  },
];

final kCardPaymentDetails = <String, dynamic>{
  'order': {'number': 42},
};

Map<String, dynamic> kBuildCardPaymentDetails() => {
  'order': {'number': 42},
};

List<Map<String, dynamic>> kBuildCardPrintTextContent() => [
  {
    'line': {'content': 'CUPOM'},
  },
];
