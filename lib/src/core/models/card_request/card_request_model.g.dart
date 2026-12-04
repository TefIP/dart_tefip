// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'card_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

Map<String, dynamic> _$CardRequestModelToJson(_CardRequestModel instance) =>
    <String, dynamic>{
      'referenceId': instance.referenceId,
      'type': _$TefIPCardTypeEnumMap[instance.type]!,
      'description': ?instance.description,
      'payload': instance.payload,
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
