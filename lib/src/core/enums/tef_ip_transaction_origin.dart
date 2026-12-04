import 'package:freezed_annotation/freezed_annotation.dart';

/// Defines who started a charge or a reversal on the TEF IP terminal.
///
/// Possible values:
/// - [api]: A request to the TEF IP HTTP API (`/transaction`).
/// - [terminal]: The operator on the terminal screen.
enum TefIPTransactionOrigin {
  /// A request to the TEF IP HTTP API (`/transaction`).
  @JsonValue('api')
  api,

  /// The operator on the terminal screen.
  @JsonValue('terminal')
  terminal,
}
