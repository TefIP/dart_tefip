import 'package:dart_tefip/src/core/converters/tef_ip_unix_datetime_converter.dart';
import 'package:dart_tefip/src/core/enums/tef_ip_card_attempt_outcome.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'card_last_attempt_model.freezed.dart';
part 'card_last_attempt_model.g.dart';

/// Model representing the last execution attempt of an order (card).
///
/// Fields:
/// - [attemptId]: Attempt identifier.
/// - [outcome]: Attempt outcome. Unrecognized values become
///   [TefIPCardAttemptOutcome.unknown].
/// - [message]: Fixed pt-BR reason for a failure or interruption, if any.
/// - [finishedAt]: Finish timestamp (Unix → DateTime); null while running.
@freezed
abstract class CardLastAttemptModel with _$CardLastAttemptModel {
  const factory CardLastAttemptModel({
    required String attemptId,
    @JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown)
    required TefIPCardAttemptOutcome outcome,
    String? message,
    @TefIPUnixDateTimeConverter() DateTime? finishedAt,
  }) = _CardLastAttemptModel;

  factory CardLastAttemptModel.fromJson(Map<String, dynamic> json) =>
      _$CardLastAttemptModelFromJson(json);
}
