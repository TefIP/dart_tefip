import 'dart:convert';
import 'dart:typed_data';
import 'package:dart_tefip/dart_tefip.dart';
import 'package:dart_tefip/src/core/base/interfaces/endpoint_interface.dart';
import 'package:dart_tefip/src/core/builders/urls/tef_ip_url_builder.dart';
import 'package:dart_tefip/src/core/constants/tef_ip_endpoints.dart';
import 'package:dart_tefip/src/core/networking/tef_ip_network_client.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

/// Endpoint responsible for sending an image to the terminal display.
///
/// Performs an HTTP `POST` request to `/display/image`
/// with raw binary data (`application/octet-stream`)
/// and returns a [SuccessResponseModel].
///
/// Parameters:
/// - [imageData]: Raw bytes of the image to be displayed.
/// - [showCloseButton]: Whether to show the close button. Defaults to `true`.
///
/// Errors:
/// - [TefIPRequestException] for request failures.
/// - [TefIPUnexpectedException] for unexpected errors.
@immutable
@protected
interface class TefIPDisplayImage implements EndpointInterface {
  /// Fixed endpoint path.
  @override
  String get endpoint => TefIPEndpoints.displayImage;

  String _buildRequestUrl({required bool showCloseButton}) {
    final url = Uri.parse(TefIpUrlBuilder.build(endpoint));
    if (showCloseButton) return url.toString();

    return url
        .replace(queryParameters: {'showCloseButton': 'false'})
        .toString();
  }

  /// Sends a binary image to be rendered on the terminal display.
  Future<SuccessResponseModel> post({
    required Uint8List imageData,
    bool showCloseButton = true,
    http.Client? client,
  }) async {
    try {
      return await TefIPNetworkingClient.post<SuccessResponseModel>(
        url: _buildRequestUrl(showCloseButton: showCloseButton),
        body: imageData,
        headers: {'Content-Type': 'application/octet-stream'},
        client: client,
        onSuccess: (json) => SuccessResponseModel.fromJson(json),
      );
    } on ClientException catch (e) {
      throw TefIPRequestException(message: e.message, statusCode: -1);
    } on TefIPRequestException {
      rethrow;
    } catch (e) {
      throw TefIPUnexpectedException(exception: e);
    }
  }

  /// Shows an image from a URL or a base64 string, sent as JSON.
  ///
  /// When [DisplayImageRequestModel.image] is a URL, the terminal downloads
  /// it first; a failed download throws [TefIPRequestException] with status
  /// code 502.
  Future<SuccessResponseModel> postSource({
    required DisplayImageRequestModel request,
    http.Client? client,
  }) async {
    try {
      return await TefIPNetworkingClient.post<SuccessResponseModel>(
        url: TefIpUrlBuilder.build(endpoint),
        body: jsonEncode(request.toJson()),
        client: client,
        onSuccess: (json) => SuccessResponseModel.fromJson(json),
      );
    } on ClientException catch (e) {
      throw TefIPRequestException(message: e.message, statusCode: -1);
    } on TefIPRequestException {
      rethrow;
    } catch (e) {
      throw TefIPUnexpectedException(exception: e);
    }
  }
}
