// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_charge_result_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CardChargeResultModel _$CardChargeResultModelFromJson(
  Map<String, dynamic> json,
) => _CardChargeResultModel(
  transactionReferenceId: json['transactionReferenceId'] as String,
  chargedTotal: (json['chargedTotal'] as num).toDouble(),
  groupCardIds:
      (json['groupCardIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  groupReferenceIds:
      (json['groupReferenceIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList() ??
      const [],
  nsu: json['nsu'] as String?,
  cAut: json['cAut'] as String?,
  tBand: json['tBand'] as String?,
  tPag: json['tPag'] as String?,
  acquirer: json['acquirer'] as String?,
  installments: (json['installments'] as num?)?.toInt() ?? 1,
  installmentType:
      $enumDecodeNullable(
        _$TefIPInstallmentTypeEnumMap,
        json['installmentType'],
      ) ??
      TefIPInstallmentType.single,
);

Map<String, dynamic> _$CardChargeResultModelToJson(
  _CardChargeResultModel instance,
) => <String, dynamic>{
  'transactionReferenceId': instance.transactionReferenceId,
  'chargedTotal': instance.chargedTotal,
  'groupCardIds': instance.groupCardIds,
  'groupReferenceIds': instance.groupReferenceIds,
  'nsu': instance.nsu,
  'cAut': instance.cAut,
  'tBand': instance.tBand,
  'tPag': instance.tPag,
  'acquirer': instance.acquirer,
  'installments': instance.installments,
  'installmentType': _$TefIPInstallmentTypeEnumMap[instance.installmentType]!,
};

const _$TefIPInstallmentTypeEnumMap = {
  TefIPInstallmentType.single: 'single',
  TefIPInstallmentType.seller: 'seller',
  TefIPInstallmentType.buyer: 'buyer',
};
