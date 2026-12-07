import 'dart:convert';

import 'package:dart_tefip/dart_tefip.dart';
import 'package:dart_tefip/src/core/base/interfaces/endpoint_interface.dart';
import 'package:dart_tefip/src/core/builders/urls/tef_ip_url_builder.dart';
import 'package:dart_tefip/src/core/constants/tef_ip_endpoints.dart';
import 'package:dart_tefip/src/core/networking/tef_ip_network_client.dart';
import 'package:dart_tefip/src/core/utils/validation/tef_ip_request_validator.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

/// Endpoint responsible for the order queue (`/card`).
///
/// A POS queues orders (cards) that the operator runs on the terminal:
/// payment, reversal, print, ask, notification and display. Orders are
/// addressed by the `referenceId` the POS sent, percent-encoded in the path.
///
/// Errors:
/// - [TefIPRequestException] for request failures (e.g. 400 invalid body,
///   404 order not found, 409 conflict, 501 type not supported).
/// - [TefIPUnexpectedException] for unexpected errors.
@immutable
@protected
interface class TefIPCard implements EndpointInterface {
  /// Fixed endpoint path.
  @override
  String get endpoint => TefIPEndpoints.card;

  /// Queues an order. Returns the order.
  ///
  /// Resending the same `referenceId` with the same body returns the
  /// existing order (idempotent resend); the same `referenceId` with a
  /// different body throws [TefIPRequestException] with status code 409.
  ///
  /// - [request] order built with one of the [CardRequestModel] factories.
  Future<CardResponseModel> post({
    required CardRequestModel request,
    http.Client? client,
    Duration? timeout,
  }) async {
    try {
      return await TefIPNetworkingClient.post<CardResponseModel>(
        url: TefIpUrlBuilder.build(endpoint),
        body: jsonEncode(request.toJson()),
        client: client,
        timeout: timeout,
        onSuccess: (json) => CardResponseModel.fromJson(json),
      );
    } on ClientException catch (e) {
      throw TefIPRequestException(message: e.message, statusCode: -1);
    } on TefIPRequestException {
      rethrow;
    } catch (e) {
      throw TefIPUnexpectedException(exception: e);
    }
  }

  /// Retrieves the order identified by [referenceId].
  Future<CardResponseModel> get({
    required String referenceId,
    http.Client? client,
    Duration? timeout,
  }) async {
    TefIPRequestValidator.cardReferenceId(referenceId);
    try {
      return await TefIPNetworkingClient.get<CardResponseModel>(
        url: TefIpUrlBuilder.build(
          TefIPEndpoints.cardByReferenceId(referenceId),
        ),
        client: client,
        timeout: timeout,
        onSuccess: (json) => CardResponseModel.fromJson(json),
      );
    } on ClientException catch (e) {
      throw TefIPRequestException(message: e.message, statusCode: -1);
    } on TefIPRequestException {
      rethrow;
    } catch (e) {
      throw TefIPUnexpectedException(exception: e);
    }
  }

  /// Cancels the pending order identified by [referenceId].
  Future<CardResponseModel> delete({
    required String referenceId,
    http.Client? client,
    Duration? timeout,
  }) async {
    TefIPRequestValidator.cardReferenceId(referenceId);
    try {
      return await TefIPNetworkingClient.delete<CardResponseModel>(
        url: TefIpUrlBuilder.build(
          TefIPEndpoints.cardByReferenceId(referenceId),
        ),
        client: client,
        timeout: timeout,
        onSuccess: (json) => CardResponseModel.fromJson(json),
      );
    } on ClientException catch (e) {
      throw TefIPRequestException(message: e.message, statusCode: -1);
    } on TefIPRequestException {
      rethrow;
    } catch (e) {
      throw TefIPUnexpectedException(exception: e);
    }
  }

  /// Marks the order identified by [referenceId] as resolved outside the
  /// terminal (`result.resolvedExternally`).
  Future<CardResponseModel> complete({
    required String referenceId,
    http.Client? client,
    Duration? timeout,
  }) async {
    TefIPRequestValidator.cardReferenceId(referenceId);
    try {
      return await TefIPNetworkingClient.post<CardResponseModel>(
        url: TefIpUrlBuilder.build(TefIPEndpoints.cardComplete(referenceId)),
        client: client,
        timeout: timeout,
        onSuccess: (json) => CardResponseModel.fromJson(json),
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
