// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'display_image_request_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DisplayImageRequestModel _$DisplayImageRequestModelFromJson(
  Map<String, dynamic> json,
) => _DisplayImageRequestModel(
  image: json['image'] as String,
  showCloseButton: json['showCloseButton'] as bool? ?? true,
);

Map<String, dynamic> _$DisplayImageRequestModelToJson(
  _DisplayImageRequestModel instance,
) => <String, dynamic>{
  'image': instance.image,
  'showCloseButton': instance.showCloseButton,
};
