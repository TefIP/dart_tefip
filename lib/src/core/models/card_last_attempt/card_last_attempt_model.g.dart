// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_last_attempt_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardLastAttemptModel _$CardLastAttemptModelFromJson(
  Map<String, dynamic> json,
) => _CardLastAttemptModel(
  attemptId: json['attemptId'] as String,
  outcome: $enumDecode(
    _$TefIPCardAttemptOutcomeEnumMap,
    json['outcome'],
    unknownValue: TefIPCardAttemptOutcome.unknown,
  ),
  message: json['message'] as String?,
  finishedAt: const TefIPUnixDateTimeConverter().fromJson(
    (json['finishedAt'] as num?)?.toInt(),
  ),
);

Map<String, dynamic> _$CardLastAttemptModelToJson(
  _CardLastAttemptModel instance,
) => <String, dynamic>{
  'attemptId': instance.attemptId,
  'outcome': _$TefIPCardAttemptOutcomeEnumMap[instance.outcome]!,
  'message': instance.message,
  'finishedAt': const TefIPUnixDateTimeConverter().toJson(instance.finishedAt),
};

const _$TefIPCardAttemptOutcomeEnumMap = {
  TefIPCardAttemptOutcome.inFlight: 'inFlight',
  TefIPCardAttemptOutcome.succeeded: 'succeeded',
  TefIPCardAttemptOutcome.failed: 'failed',
  TefIPCardAttemptOutcome.interrupted: 'interrupted',
  TefIPCardAttemptOutcome.unknown: 'unknown',
};
