import 'package:dart_tefip/src/core/models/display_image_request/display_image_request_model.dart';
import 'package:test/test.dart';

import '../../../../testing/mocks/models/display_image_request_model_mock.dart';

void main() {
  group('DisplayImageRequestModel', () {
    group('fromJson', () {
      test('showCloseButton defaults to true when absent', () {
        final model = DisplayImageRequestModel.fromJson({
          'image': kDisplayImageUrl,
        });

        expect(model.image, equals(kDisplayImageUrl));
        expect(model.showCloseButton, isTrue);
      });
    });

    group('toJson', () {
      test('serializes image and showCloseButton', () {
        expect(
          kDisplayImageUrlRequest.toJson(),
          equals({'image': kDisplayImageUrl, 'showCloseButton': true}),
        );
      });

      test('round-trip preserves data', () {
        const model = DisplayImageRequestModel(
          image: 'iVBORw0KGgo=',
          showCloseButton: false,
        );

        expect(
          DisplayImageRequestModel.fromJson(model.toJson()),
          equals(model),
        );
      });
    });
  });
}
