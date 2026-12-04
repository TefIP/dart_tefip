import 'package:freezed_annotation/freezed_annotation.dart';

/// Defines the outcome of the last execution attempt of an order (card).
///
/// Possible values:
/// - [inFlight]: The attempt is still running.
/// - [succeeded]: The attempt finished successfully.
/// - [failed]: The attempt failed (e.g. declined by the acquirer).
/// - [interrupted]: The attempt was interrupted (e.g. the app restarted).
/// - [unknown]: An outcome this SDK version does not recognize yet.
enum TefIPCardAttemptOutcome {
  /// The attempt is still running.
  @JsonValue('inFlight')
  inFlight,

  /// The attempt finished successfully.
  @JsonValue('succeeded')
  succeeded,

  /// The attempt failed.
  @JsonValue('failed')
  failed,

  /// The attempt was interrupted.
  @JsonValue('interrupted')
  interrupted,

  /// An outcome this SDK version does not recognize yet.
  unknown,
}
