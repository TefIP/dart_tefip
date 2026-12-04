// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_response_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardResponseModel _$CardResponseModelFromJson(Map<String, dynamic> json) =>
    _CardResponseModel(
      id: json['id'] as String,
      referenceId: json['referenceId'] as String,
      type: $enumDecode(
        _$TefIPCardTypeEnumMap,
        json['type'],
        unknownValue: TefIPCardType.unknown,
      ),
      status: $enumDecode(
        _$TefIPCardStatusEnumMap,
        json['status'],
        unknownValue: TefIPCardStatus.unknown,
      ),
      description: json['description'] as String?,
      amount: (json['amount'] as num?)?.toDouble(),
      createdAt: const TefIPUnixDateTimeConverter().fromJson(
        (json['createdAt'] as num?)?.toInt(),
      ),
      updatedAt: const TefIPUnixDateTimeConverter().fromJson(
        (json['updatedAt'] as num?)?.toInt(),
      ),
      lastAttempt: json['lastAttempt'] == null
          ? null
          : CardLastAttemptModel.fromJson(
              json['lastAttempt'] as Map<String, dynamic>,
            ),
      result: json['result'] == null
          ? null
          : CardResultModel.fromJson(json['result'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CardResponseModelToJson(
  _CardResponseModel instance,
) => <String, dynamic>{
  'id': instance.id,
  'referenceId': instance.referenceId,
  'type': _$TefIPCardTypeEnumMap[instance.type]!,
  'status': _$TefIPCardStatusEnumMap[instance.status]!,
  'description': instance.description,
  'amount': instance.amount,
  'createdAt': const TefIPUnixDateTimeConverter().toJson(instance.createdAt),
  'updatedAt': const TefIPUnixDateTimeConverter().toJson(instance.updatedAt),
  'lastAttempt': instance.lastAttempt?.toJson(),
  'result': instance.result?.toJson(),
};

const _$TefIPCardTypeEnumMap = {
  TefIPCardType.payment: 'payment',
  TefIPCardType.reversal: 'reversal',
  TefIPCardType.printText: 'print_text',
  TefIPCardType.printImage: 'print_image',
  TefIPCardType.printXml: 'print_xml',
  TefIPCardType.printAcbr: 'print_acbr',
  TefIPCardType.ask: 'ask',
  TefIPCardType.askForm: 'ask_form',
  TefIPCardType.notification: 'notification',
  TefIPCardType.displayText: 'display_text',
  TefIPCardType.displayImage: 'display_image',
  TefIPCardType.unknown: 'unknown',
};

const _$TefIPCardStatusEnumMap = {
  TefIPCardStatus.pending: 'pending',
  TefIPCardStatus.executing: 'executing',
  TefIPCardStatus.completed: 'completed',
  TefIPCardStatus.reversed: 'reversed',
  TefIPCardStatus.cancelled: 'cancelled',
  TefIPCardStatus.unknown: 'unknown',
};
