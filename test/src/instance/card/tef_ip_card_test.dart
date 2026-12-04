import 'dart:convert';

import 'package:dart_tefip/dart_tefip.dart';
import 'package:dart_tefip/src/core/builders/urls/tef_ip_url_builder.dart';
import 'package:dart_tefip/src/core/constants/tef_ip_endpoints.dart';
import 'package:dart_tefip/src/instance/card/tef_ip_card.dart';
import 'package:dart_tefip/src/instance/configs/tefip_configs.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

import '../../../../testing/mocks/models/card_request_model_mock.dart';
import '../../../../testing/mocks/models/card_response_model_mock.dart';
import '../../../../testing/mocks/networking/tef_ip_networking_client_test.dart';
import '../../../../testing/mocks/shared/base_url_mock.dart';
import '../../../../testing/mocks/shared/uri_mock.dart';

void main() {
  group('TefIPCard', () {
    late TefIPCard card;
    late MockHttpClient kHttpClient;

    final httpError = http.ClientException('Error');

    setUpAll(() {
      TefIP.baseUrl = kBaseUrl;
      registerFallbackValue(UriMock());
      registerFallbackValue(<String, String>{});
    });

    tearDownAll(() {
      TefIPConfigs.baseUrl = null;
    });

    setUp(() {
      kHttpClient = MockHttpClient();
      card = TefIPCard();
    });

    void stubPost(http.Response response) {
      when(
        () => kHttpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
          encoding: any(named: 'encoding'),
        ),
      ).thenAnswer((_) async => response);
    }

    http.Response cardResponse(int statusCode) =>
        http.Response(jsonEncode(kCardResponseCompletedJson), statusCode);

    group('post', () {
      test(
        'should return CardResponseModel when the order is created',
        () async {
          stubPost(cardResponse(201));

          final result = await card.post(
            request: kCardPaymentRequest,
            client: kHttpClient,
          );

          expect(result, equals(kCardResponseCompleted));

          verify(
            () => kHttpClient.post(
              Uri.parse(TefIpUrlBuilder.build(TefIPEndpoints.card)),
              headers: any(named: 'headers'),
              body: jsonEncode(kCardPaymentRequest.toJson()),
            ),
          ).called(1);
        },
      );

      test('should return CardResponseModel on an idempotent resend', () async {
        stubPost(cardResponse(200));

        final result = await card.post(
          request: kCardPaymentRequest,
          client: kHttpClient,
        );

        expect(result, equals(kCardResponseCompleted));
      });

      test('should throw TefIPRequestException with 409 on conflict', () async {
        stubPost(http.Response('{"code":409,"message":"Conflito"}', 409));

        await expectLater(
          () => card.post(request: kCardPaymentRequest, client: kHttpClient),
          throwsA(
            isA<TefIPRequestException>().having(
              (e) => e.statusCode,
              'statusCode',
              409,
            ),
          ),
        );
      });

      test('should throw TefIPRequestException on ClientException', () async {
        when(
          () => kHttpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          ),
        ).thenThrow(httpError);

        expect(
          () => card.post(request: kCardPaymentRequest, client: kHttpClient),
          throwsA(isA<TefIPRequestException>()),
        );
      });

      test('should throw TefIPUnexpectedException on unknown error', () async {
        when(
          () => kHttpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          ),
        ).thenThrow(Exception('Unexpected error'));

        expect(
          () => card.post(request: kCardPaymentRequest, client: kHttpClient),
          throwsA(isA<TefIPUnexpectedException>()),
        );
      });
    });

    group('get', () {
      test('should return CardResponseModel by referenceId', () async {
        when(
          () => kHttpClient.get(any(), headers: any(named: 'headers')),
        ).thenAnswer((_) async => cardResponse(200));

        final result = await card.get(
          referenceId: kCardReferenceId,
          client: kHttpClient,
        );

        expect(result, equals(kCardResponseCompleted));

        verify(
          () => kHttpClient.get(
            Uri.parse('$kBaseUrl/card/$kCardReferenceId'),
            headers: any(named: 'headers'),
          ),
        ).called(1);
      });

      test('should percent-encode the referenceId in the path', () async {
        when(
          () => kHttpClient.get(any(), headers: any(named: 'headers')),
        ).thenAnswer((_) async => cardResponse(200));

        await card.get(
          referenceId: kCardReferenceIdWithSpecialChars,
          client: kHttpClient,
        );

        final uri =
            verify(
                  () => kHttpClient.get(
                    captureAny(),
                    headers: any(named: 'headers'),
                  ),
                ).captured.single
                as Uri;
        expect(uri.toString(), equals('$kBaseUrl/card/Mesa%2012%2FA'));
      });

      test(
        'should throw TefIPRequestException with 404 when not found',
        () async {
          when(
            () => kHttpClient.get(any(), headers: any(named: 'headers')),
          ).thenAnswer(
            (_) async => http.Response('{"code":404,"message":"x"}', 404),
          );

          await expectLater(
            () => card.get(referenceId: kCardReferenceId, client: kHttpClient),
            throwsA(
              isA<TefIPRequestException>().having(
                (e) => e.statusCode,
                'statusCode',
                404,
              ),
            ),
          );
        },
      );

      test('should throw TefIPRequestException on ClientException', () async {
        when(
          () => kHttpClient.get(any(), headers: any(named: 'headers')),
        ).thenThrow(httpError);

        expect(
          () => card.get(referenceId: kCardReferenceId, client: kHttpClient),
          throwsA(isA<TefIPRequestException>()),
        );
      });

      test('should throw TefIPUnexpectedException on unknown error', () async {
        when(
          () => kHttpClient.get(any(), headers: any(named: 'headers')),
        ).thenThrow(Exception('Unexpected error'));

        expect(
          () => card.get(referenceId: kCardReferenceId, client: kHttpClient),
          throwsA(isA<TefIPUnexpectedException>()),
        );
      });
    });

    group('delete', () {
      test('should cancel the order by encoded referenceId', () async {
        when(
          () => kHttpClient.delete(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
            encoding: any(named: 'encoding'),
          ),
        ).thenAnswer((_) async => cardResponse(200));

        final result = await card.delete(
          referenceId: kCardReferenceIdWithSpecialChars,
          client: kHttpClient,
        );

        expect(result, equals(kCardResponseCompleted));

        final uri =
            verify(
                  () => kHttpClient.delete(
                    captureAny(),
                    headers: any(named: 'headers'),
                  ),
                ).captured.single
                as Uri;
        expect(uri.toString(), equals('$kBaseUrl/card/Mesa%2012%2FA'));
      });

      test('should throw TefIPRequestException on ClientException', () async {
        when(
          () => kHttpClient.delete(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          ),
        ).thenThrow(httpError);

        expect(
          () => card.delete(referenceId: kCardReferenceId, client: kHttpClient),
          throwsA(isA<TefIPRequestException>()),
        );
      });

      test('should throw TefIPRequestException with 409 on conflict', () async {
        when(
          () => kHttpClient.delete(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
            encoding: any(named: 'encoding'),
          ),
        ).thenAnswer(
          (_) async => http.Response('{"code":409,"message":"x"}', 409),
        );

        await expectLater(
          () => card.delete(referenceId: kCardReferenceId, client: kHttpClient),
          throwsA(
            isA<TefIPRequestException>().having(
              (e) => e.statusCode,
              'statusCode',
              409,
            ),
          ),
        );
      });

      test('should throw TefIPUnexpectedException on unknown error', () async {
        when(
          () => kHttpClient.delete(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          ),
        ).thenThrow(Exception('Unexpected error'));

        expect(
          () => card.delete(referenceId: kCardReferenceId, client: kHttpClient),
          throwsA(isA<TefIPUnexpectedException>()),
        );
      });
    });

    group('complete', () {
      test('should post without body to the complete path', () async {
        stubPost(cardResponse(200));

        final result = await card.complete(
          referenceId: kCardReferenceIdWithSpecialChars,
          client: kHttpClient,
        );

        expect(result, equals(kCardResponseCompleted));

        final captured = verify(
          () => kHttpClient.post(
            captureAny(),
            headers: any(named: 'headers'),
            body: captureAny(named: 'body'),
          ),
        ).captured;
        expect(
          (captured[0] as Uri).toString(),
          equals('$kBaseUrl/card/Mesa%2012%2FA/complete'),
        );
        expect(captured[1], isNull);
      });

      test('should throw TefIPUnexpectedException on unknown error', () async {
        when(
          () => kHttpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          ),
        ).thenThrow(Exception('Unexpected error'));

        expect(
          () => card.complete(
            referenceId: kCardReferenceId,
            client: kHttpClient,
          ),
          throwsA(isA<TefIPUnexpectedException>()),
        );
      });

      test('should throw TefIPRequestException on ClientException', () async {
        when(
          () => kHttpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
          ),
        ).thenThrow(httpError);

        await expectLater(
          () => card.complete(
            referenceId: kCardReferenceId,
            client: kHttpClient,
          ),
          throwsA(
            isA<TefIPRequestException>().having(
              (e) => e.statusCode,
              'statusCode',
              -1,
            ),
          ),
        );
      });

      test(
        'should throw TefIPRequestException with 404 when not found',
        () async {
          stubPost(http.Response('{"code":404,"message":"x"}', 404));

          await expectLater(
            () => card.complete(
              referenceId: kCardReferenceId,
              client: kHttpClient,
            ),
            throwsA(
              isA<TefIPRequestException>().having(
                (e) => e.statusCode,
                'statusCode',
                404,
              ),
            ),
          );
        },
      );
    });
  });
}
