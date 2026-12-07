import 'dart:convert';
import 'package:dart_tefip/dart_tefip.dart';
import 'package:dart_tefip/src/core/base/interfaces/endpoint_interface.dart';
import 'package:dart_tefip/src/core/builders/urls/tef_ip_url_builder.dart';
import 'package:dart_tefip/src/core/constants/tef_ip_endpoints.dart';
import 'package:dart_tefip/src/core/constants/tef_ip_strings.dart';
import 'package:dart_tefip/src/core/networking/tef_ip_network_client.dart';
import 'package:dart_tefip/src/core/utils/validation/tef_ip_request_validator.dart';
import 'package:http/http.dart';
import 'package:http/http.dart' as http;
import 'package:meta/meta.dart';

/// Endpoint responsible for managing terminal transactions.
///
/// Provides methods to retrieve, query, and create transactions
/// via HTTP requests to `/transaction`.
///
/// Errors:
/// - [TefIPRequestException] for request failures.
/// - [TefIPUnexpectedException] for unexpected errors.
@immutable
@protected
interface class TefIPTransaction implements EndpointInterface {
  /// Fixed endpoint path.
  @override
  String get endpoint => TefIPEndpoints.transaction;

  /// Retrieves all transactions as a list of [TransactionModel].
  Future<List<TransactionModel>> getAll({http.Client? client}) async {
    try {
      return await TefIPNetworkingClient.get<List<TransactionModel>>(
        url: TefIpUrlBuilder.build(endpoint),
        client: client,
        onSuccess: (json) => List<TransactionModel>.from(
          json.map((e) => TransactionModel.fromJson(e)),
        ),
      );
    } on ClientException catch (e) {
      throw TefIPRequestException(message: e.message, statusCode: -1);
    } on TefIPRequestException {
      rethrow;
    } catch (e) {
      throw TefIPUnexpectedException(exception: e);
    }
  }

  /// Retrieves a specific transaction by [referenceId].
  Future<TransactionModel> get({
    required String referenceId,
    http.Client? client,
  }) async {
    TefIPRequestValidator.pathSegment(referenceId, 'referenceId');
    try {
      return await TefIPNetworkingClient.get<TransactionModel>(
        url: TefIpUrlBuilder.build(endpoint, param: referenceId),
        client: client,
        onSuccess: (json) => TransactionModel.fromJson(json),
      );
    } on ClientException catch (e) {
      throw TefIPRequestException(message: e.message, statusCode: -1);
    } on TefIPRequestException {
      rethrow;
    } catch (e) {
      throw TefIPUnexpectedException(exception: e);
    }
  }

  TransactionRequestModel _checkedCharge(
    TransactionRequestModel request,
    String? callerName,
  ) {
    TefIPRequestValidator.callerName(callerName);
    final referenceId = request.referenceId;
    if (referenceId != null) {
      TefIPRequestValidator.pathSegment(referenceId, 'referenceId');
    }
    return request.copyWith(
      amount: TefIPMoney.toChargeAmount(request.amount, 'amount'),
    );
  }

  /// Creates a new transaction on the terminal.
  ///
  /// Parameters:
  /// - [transactionRequest]: Transaction data to be processed.
  /// - [callerName]: Optional identification of who requested the charge,
  ///   sent as the `X-Caller-Name` header and stored with the transaction.
  ///   The server accepts 1–64 characters from `A-Za-z0-9 ._-` and answers
  ///   400 otherwise. The header is omitted when `null`.
  Future<TransactionResponseModel> post({
    required TransactionRequestModel transactionRequest,
    String? callerName,
    http.Client? client,
  }) async {
    final request = _checkedCharge(transactionRequest, callerName);
    try {
      return await TefIPNetworkingClient.post<TransactionResponseModel>(
        url: TefIpUrlBuilder.build(endpoint),
        body: jsonEncode(request.toJson()),
        headers: {TefIPStrings.callerNameHeader: ?callerName},
        client: client,
        movesMoney: true,
        onSuccess: (json) => TransactionResponseModel.fromJson(json),
      );
    } on ClientException catch (e) {
      throw TefIPRequestException(
        message: e.message,
        statusCode: -1,
        outcomeUnknown: true,
      );
    } on TefIPRequestException {
      rethrow;
    } catch (e) {
      throw TefIPUnexpectedException(exception: e, outcomeUnknown: true);
    }
  }
}
