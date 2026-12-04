import 'package:dart_tefip/dart_tefip.dart';

const kCardReferenceId = 'PDV-0091';

const kCardReferenceIdWithSpecialChars = 'Mesa 12/A';

final kCardResponseCompletedJson = <String, dynamic>{
  'id': '0193a5b4-7c1e-7d2a-9f00-000000000001',
  'referenceId': kCardReferenceId,
  'type': 'payment',
  'status': 'completed',
  'description': 'Mesa 12',
  'amount': 60.0,
  'createdAt': 1763560000,
  'updatedAt': 1763560100,
  'lastAttempt': {
    'attemptId': '0193a5b4-7c1e-7d2a-9f00-0000000000a1',
    'outcome': 'succeeded',
    'message': null,
    'finishedAt': 1763560100,
  },
  'result': {
    'charge': {
      'transactionReferenceId': '0193a5b4-7c1e-7d2a-9f00-0000000000a1',
      'chargedTotal': 100.0,
      'groupCardIds': [
        '0193a5b4-7c1e-7d2a-9f00-000000000001',
        '0193a5b4-7c1e-7d2a-9f00-000000000002',
      ],
      'groupReferenceIds': ['PDV-0091', 'PDV-0092'],
      'nsu': '123',
      'cAut': '456',
      'tBand': '01',
      'tPag': '03',
      'acquirer': 'Getnet',
      'installments': 1,
      'installmentType': 'single',
    },
  },
};

final kCardResponseCompleted = CardResponseModel.fromJson(
  kCardResponseCompletedJson,
);

final kCardResponsePendingJson = <String, dynamic>{
  'id': '0193a5b4-7c1e-7d2a-9f00-000000000003',
  'referenceId': 'PDV-0093',
  'type': 'print_text',
  'status': 'pending',
  'createdAt': 1763560000,
  'updatedAt': 1763560000,
  'lastAttempt': null,
};

final kCardResponsePending = CardResponseModel.fromJson(
  kCardResponsePendingJson,
);

final kCardResponseAskJson = <String, dynamic>{
  ...kCardResponsePendingJson,
  'type': 'ask',
  'status': 'completed',
  'result': {
    'answers': [
      {'id': 1, 'value': 'SIM'},
    ],
  },
};

final kCardResponseReversalJson = <String, dynamic>{
  ...kCardResponsePendingJson,
  'type': 'reversal',
  'status': 'completed',
  'result': {
    'reversal': {
      'transactionReferenceId': '0193a5b4-7c1e-7d2a-9f00-0000000000a1',
      'alreadyReversed': true,
    },
  },
};

final kCardResponseResolvedJson = <String, dynamic>{
  ...kCardResponsePendingJson,
  'status': 'completed',
  'result': {'resolvedExternally': true},
};
