// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardResultModel _$CardResultModelFromJson(Map<String, dynamic> json) =>
    _CardResultModel(
      charge: json['charge'] == null
          ? null
          : CardChargeResultModel.fromJson(
              json['charge'] as Map<String, dynamic>,
            ),
      reversal: json['reversal'] == null
          ? null
          : CardReversalResultModel.fromJson(
              json['reversal'] as Map<String, dynamic>,
            ),
      answers: (json['answers'] as List<dynamic>?)
          ?.map((e) => AnswerModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      resolvedExternally: json['resolvedExternally'] as bool?,
    );

Map<String, dynamic> _$CardResultModelToJson(_CardResultModel instance) =>
    <String, dynamic>{
      'charge': instance.charge?.toJson(),
      'reversal': instance.reversal?.toJson(),
      'answers': instance.answers?.map((e) => e.toJson()).toList(),
      'resolvedExternally': instance.resolvedExternally,
    };
