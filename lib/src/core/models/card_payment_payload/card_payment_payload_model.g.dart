// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_payment_payload_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CardPaymentPayloadModelToJson(
  _CardPaymentPayloadModel instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'tPag': ?_$TefIPCardPaymentTypeEnumMap[instance.type],
  'installments': instance.installments,
  'installmentType': _$TefIPInstallmentTypeEnumMap[instance.installmentType]!,
  'details': ?const TefIPDetailsConverter().toJson(instance.details),
};

const _$TefIPCardPaymentTypeEnumMap = {
  TefIPCardPaymentType.credit: '03',
  TefIPCardPaymentType.debit: '04',
  TefIPCardPaymentType.voucherFood: '10',
  TefIPCardPaymentType.voucherMeal: '11',
  TefIPCardPaymentType.voucherFuel: '13',
  TefIPCardPaymentType.pix: '17',
};

const _$TefIPInstallmentTypeEnumMap = {
  TefIPInstallmentType.single: 'single',
  TefIPInstallmentType.seller: 'seller',
  TefIPInstallmentType.buyer: 'buyer',
};
