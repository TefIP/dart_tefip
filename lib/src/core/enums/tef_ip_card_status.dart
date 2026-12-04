import 'package:freezed_annotation/freezed_annotation.dart';

/// Defines the status of an order (card) in the TEF IP order queue.
///
/// Possible values:
/// - [pending]: Waiting for the operator.
/// - [executing]: Running on the terminal.
/// - [completed]: Finished successfully.
/// - [reversed]: Completed payment whose transaction was reversed.
/// - [cancelled]: Cancelled before running.
/// - [unknown]: A status this SDK version does not recognize yet.
enum TefIPCardStatus {
  /// Waiting for the operator.
  @JsonValue('pending')
  pending,

  /// Running on the terminal.
  @JsonValue('executing')
  executing,

  /// Finished successfully.
  @JsonValue('completed')
  completed,

  /// Completed payment whose transaction was reversed by any path.
  @JsonValue('reversed')
  reversed,

  /// Cancelled before running.
  @JsonValue('cancelled')
  cancelled,

  /// A status this SDK version does not recognize yet.
  unknown,
}
