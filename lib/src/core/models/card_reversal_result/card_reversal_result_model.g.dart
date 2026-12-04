// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_reversal_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardReversalResultModel _$CardReversalResultModelFromJson(
  Map<String, dynamic> json,
) => _CardReversalResultModel(
  transactionReferenceId: json['transactionReferenceId'] as String,
  alreadyReversed: json['alreadyReversed'] as bool? ?? false,
);

Map<String, dynamic> _$CardReversalResultModelToJson(
  _CardReversalResultModel instance,
) => <String, dynamic>{
  'transactionReferenceId': instance.transactionReferenceId,
  'alreadyReversed': instance.alreadyReversed,
};
