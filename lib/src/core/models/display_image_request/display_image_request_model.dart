import 'package:freezed_annotation/freezed_annotation.dart';

part 'display_image_request_model.freezed.dart';
part 'display_image_request_model.g.dart';

@freezed
/// Request model responsible for showing an image on the terminal display
/// from a URL or a base64 string.
///
/// Fields:
/// - [image]: An `http(s)` URL of the image or the image encoded in base64.
///   Strings starting with `http://` or `https://` are treated as a URL and
///   downloaded by the terminal (up to 20 MiB, 15 seconds, 8192 x 8192 px);
///   a failed download answers 502 and opens no screen.
/// - [showCloseButton]: Whether the close button is shown over the image.
///   Default: `true`.
///
/// Generated:
/// - `fromJson` factory for deserialization.
/// - `toJson` method via Freezed/JsonSerializable.
abstract class DisplayImageRequestModel with _$DisplayImageRequestModel {
  const factory DisplayImageRequestModel({
    required String image,
    @Default(true) bool showCloseButton,
  }) = _DisplayImageRequestModel;

  factory DisplayImageRequestModel.fromJson(
    Map<String, dynamic> json,
  ) => _$DisplayImageRequestModelFromJson(json);
}
