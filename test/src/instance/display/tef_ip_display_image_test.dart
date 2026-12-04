import 'dart:convert';
import 'dart:typed_data';
import 'package:dart_tefip/dart_tefip.dart';
import 'package:dart_tefip/src/core/builders/urls/tef_ip_url_builder.dart';
import 'package:dart_tefip/src/core/constants/tef_ip_endpoints.dart';
import 'package:dart_tefip/src/instance/configs/tefip_configs.dart';
import 'package:dart_tefip/src/instance/display/tef_ip_display_image.dart';
import 'package:http/http.dart' as http;
import 'package:mocktail/mocktail.dart';
import 'package:test/test.dart';

import '../../../../testing/mocks/models/display_image_request_model_mock.dart';
import '../../../../testing/mocks/networking/tef_ip_networking_client_test.dart';
import '../../../../testing/mocks/shared/base_url_mock.dart';
import '../../../../testing/mocks/shared/image_mock.dart';
import '../../../../testing/mocks/shared/success_response_mock.dart';
import '../../../../testing/mocks/shared/uri_mock.dart';

void main() {
  group('TefIPDisplayImage', () {
    late TefIPDisplayImage displayImage;
    late MockHttpClient kHttpClient;

    setUp(() {
      kHttpClient = MockHttpClient();
      displayImage = TefIPDisplayImage();
    });

    setUpAll(() {
      TefIP.baseUrl = kBaseUrl;
      registerFallbackValue(UriMock());
      registerFallbackValue(<String, String>{});
      registerFallbackValue(Uint8List(0));
    });

    tearDownAll(() {
      TefIPConfigs.baseUrl = null;
    });

    test('should return SuccessResponseModel on success', () async {
      final expectedUrl = TefIpUrlBuilder.build(TefIPEndpoints.displayImage);
      final successJson = kSuccessResponse.toJson();
      final response = http.Response(jsonEncode(successJson), 200);

      when(
        () => kHttpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
          encoding: any(named: 'encoding'),
        ),
      ).thenAnswer((_) async => response);

      final result = await displayImage.post(
        imageData: kImage,
        client: kHttpClient,
      );

      expect(result, equals(kSuccessResponse));

      verify(
        () => kHttpClient.post(
          Uri.parse(expectedUrl),
          headers: {'Content-Type': 'application/octet-stream'},
          body: kImage,
        ),
      ).called(1);
    });

    test('should omit close button from display image', () async {
      final response = http.Response(
        jsonEncode(kSuccessResponse.toJson()),
        200,
      );

      when(
        () => kHttpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
          encoding: any(named: 'encoding'),
        ),
      ).thenAnswer((_) async => response);

      await displayImage.post(
        imageData: kImage,
        showCloseButton: false,
        client: kHttpClient,
      );

      verify(
        () => kHttpClient.post(
          Uri.parse('$kBaseUrl/display/image?showCloseButton=false'),
          headers: {'Content-Type': 'application/octet-stream'},
          body: kImage,
        ),
      ).called(1);
    });

    group('postSource', () {
      test('should post the JSON body without query params', () async {
        final expectedUrl = TefIpUrlBuilder.build(TefIPEndpoints.displayImage);

        when(
          () => kHttpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
            encoding: any(named: 'encoding'),
          ),
        ).thenAnswer(
          (_) async =>
              http.Response(jsonEncode(kSuccessResponse.toJson()), 200),
        );

        final result = await displayImage.postSource(
          request: kDisplayImageUrlRequest,
          client: kHttpClient,
        );

        expect(result, equals(kSuccessResponse));

        verify(
          () => kHttpClient.post(
            Uri.parse(expectedUrl),
            headers: any(named: 'headers'),
            body: jsonEncode({
              'image': kDisplayImageUrl,
              'showCloseButton': true,
            }),
          ),
        ).called(1);
      });

      test('should throw TefIPRequestException with 502 when the download '
          'fails', () async {
        when(
          () => kHttpClient.post(
            any(),
            headers: any(named: 'headers'),
            body: any(named: 'body'),
            encoding: any(named: 'encoding'),
          ),
        ).thenAnswer(
          (_) async => http.Response.bytes(
            utf8.encode(
              jsonEncode({
                'code': 502,
                'message': 'Não foi possível baixar a imagem da URL informada',
              }),
            ),
            502,
          ),
        );

        await expectLater(
          () => displayImage.postSource(
            request: kDisplayImageUrlRequest,
            client: kHttpClient,
          ),
          throwsA(
            isA<TefIPRequestException>()
                .having((e) => e.statusCode, 'statusCode', 502)
                .having(
                  (e) => e.message,
                  'message',
                  'Não foi possível baixar a imagem da URL informada',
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
        ).thenThrow(http.ClientException('Network error'));

        expect(
          () => displayImage.postSource(
            request: kDisplayImageUrlRequest,
            client: kHttpClient,
          ),
          throwsA(isA<TefIPRequestException>()),
        );
      });

      test(
        'should wrap unknown errors into TefIPUnexpectedException',
        () async {
          when(
            () => kHttpClient.post(
              any(),
              headers: any(named: 'headers'),
              body: any(named: 'body'),
            ),
          ).thenThrow(Exception('Unexpected error'));

          expect(
            () => displayImage.postSource(
              request: kDisplayImageUrlRequest,
              client: kHttpClient,
            ),
            throwsA(isA<TefIPUnexpectedException>()),
          );
        },
      );
    });

    test('should throw TefIPRequestException on ClientException', () async {
      when(
        () => kHttpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        ),
      ).thenThrow(http.ClientException('Network error'));

      expect(
        () => displayImage.post(
          imageData: kImage,
          client: kHttpClient,
        ),
        throwsA(isA<TefIPRequestException>()),
      );
    });

    test('should rethrow TefIPRequestException', () async {
      final errorResponse = http.Response('{"message":"Bad request"}', 400);

      when(
        () => kHttpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        ),
      ).thenAnswer((_) async => errorResponse);

      expect(
        () => displayImage.post(
          imageData: kImage,
          client: kHttpClient,
        ),
        throwsA(isA<TefIPRequestException>()),
      );
    });

    test('should wrap unknown errors into TefIPUnexpectedException', () async {
      when(
        () => kHttpClient.post(
          any(),
          headers: any(named: 'headers'),
          body: any(named: 'body'),
        ),
      ).thenThrow(Exception('Unexpected error'));

      expect(
        () => displayImage.post(
          imageData: kImage,
          client: kHttpClient,
        ),
        throwsA(isA<TefIPUnexpectedException>()),
      );
    });
  });
}
