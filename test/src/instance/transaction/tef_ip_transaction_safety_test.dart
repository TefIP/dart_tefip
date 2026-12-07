import 'dart:convert';

import 'package:dart_tefip/dart_tefip.dart';
import 'package:dart_tefip/src/instance/reversal/tef_ip_reversal.dart';
import 'package:dart_tefip/src/instance/transaction/tef_ip_transaction.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

import '../../../../testing/mocks/models/transaction_request_model_mock.dart';
import '../../../../testing/mocks/models/transaction_response_model_mock.dart';
import '../../../../testing/mocks/networking/tef_ip_networking_client_test.dart';
import '../../../../testing/mocks/shared/money_safety_mock.dart';
import '../../../../testing/mocks/shared/reference_id_mock.dart';
import '../../../../testing/mocks/shared/uri_mock.dart';

void main() {
  late MockHttpClient kHttpClient;

  setUpAll(() {
    registerFallbackValue(UriMock());
    registerFallbackValue(<String, String>{});
  });

  setUp(() => kHttpClient = MockHttpClient());

  When<Future<http.Response>> whenPost() => when(
    () => kHttpClient.post(
      any(),
      headers: any(named: 'headers'),
      body: any(named: 'body'),
      encoding: any(named: 'encoding'),
    ),
  );

  void reply(String body, int status) => whenPost().thenAnswer(
    (_) async => http.Response.bytes(utf8.encode(body), status),
  );

  Future<Object?> charge({TransactionRequestModel? request, String? caller}) =>
      TefIPTransaction().post(
        transactionRequest: request ?? kTransactionRequest,
        callerName: caller,
        client: kHttpClient,
      );

  Future<Object?> reverse({String? referenceId}) => TefIPReversal().post(
    referenceId: referenceId ?? kReferenceId,
    client: kHttpClient,
  );

  Matcher requestError(int status, {required bool unknown}) => throwsA(
    isA<TefIPRequestException>()
        .having((e) => e.statusCode, 'statusCode', status)
        .having((e) => e.outcomeUnknown, 'outcomeUnknown', unknown),
  );

  group('input refused before sending', () {
    tearDown(() => verifyZeroInteractions(kHttpClient));

    test('should refuse an amount with more than two decimals', () async {
      await expectLater(
        charge(request: kTransactionRequest.copyWith(amount: 10.005)),
        throwsArgumentError,
      );
    });

    for (final referenceId in kUnaddressableReferenceIds) {
      test('should refuse the referenceId "$referenceId"', () async {
        final request = kTransactionRequest.copyWith(referenceId: referenceId);
        await expectLater(charge(request: request), throwsArgumentError);
        await expectLater(
          reverse(referenceId: referenceId),
          throwsArgumentError,
        );
        await expectLater(
          TefIPTransaction().get(
            referenceId: referenceId,
            client: kHttpClient,
          ),
          throwsArgumentError,
        );
      });
    }

    for (final callerName in [...kRefusedCallerNames, 'a' * 65]) {
      test('should refuse the caller name "$callerName"', () async {
        await expectLater(charge(caller: callerName), throwsArgumentError);
      });
    }
  });

  test('should accept a charge without referenceId', () async {
    reply(jsonEncode(kTransactionResponse.toJson()), 200);

    await expectLater(
      charge(request: kTransactionRequest.copyWith(referenceId: null)),
      completes,
    );
  });

  for (final operation in {'charge': charge, 'reversal': reverse}.entries) {
    group('${operation.key} outcome', () {
      for (final status in [408, 500, 502, 504]) {
        test('should be unknown on $status', () async {
          reply('x', status);
          await expectLater(
            operation.value(),
            requestError(status, unknown: true),
          );
        });
      }

      for (final status in [400, 401, 403]) {
        test('should be known on $status', () async {
          reply('Unauthorized', status);
          await expectLater(
            operation.value(),
            requestError(status, unknown: false),
          );
        });
      }

      test('should be known on a 503 sent by the terminal', () async {
        reply(kTerminalBusyBody, 503);
        await expectLater(operation.value(), requestError(503, unknown: false));
      });

      for (final body in kProxyBodies) {
        test('should be unknown on a 503 from a proxy: "$body"', () async {
          reply(body, 503);
          await expectLater(
            operation.value(),
            requestError(503, unknown: true),
          );
        });
      }

      test('should be unknown when the connection drops', () async {
        whenPost().thenThrow(http.ClientException('reset'));
        await expectLater(operation.value(), requestError(-1, unknown: true));
      });

      test('should be unknown when the response is unreadable', () async {
        reply('{"nsu":', 200);
        await expectLater(
          operation.value(),
          throwsA(
            isA<TefIPUnexpectedException>().having(
              (e) => e.outcomeUnknown,
              'outcomeUnknown',
              isTrue,
            ),
          ),
        );
      });
    });
  }
}
