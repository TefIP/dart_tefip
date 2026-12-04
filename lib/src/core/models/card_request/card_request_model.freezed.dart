// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CardRequestModel {

 String get referenceId; TefIPCardType get type;@JsonKey(includeIfNull: false) String? get description; Map<String, dynamic> get payload;

  /// Serializes this CardRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardRequestModel&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other.payload, payload));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,referenceId,type,description,const DeepCollectionEquality().hash(payload));

@override
String toString() {
  return 'CardRequestModel(referenceId: $referenceId, type: $type, description: $description, payload: $payload)';
}


}





/// @nodoc
@JsonSerializable(createFactory: false)

class _CardRequestModel implements CardRequestModel {
  const _CardRequestModel({required this.referenceId, required this.type, @JsonKey(includeIfNull: false) this.description, required final  Map<String, dynamic> payload}): _payload = payload;
  

@override final  String referenceId;
@override final  TefIPCardType type;
@override@JsonKey(includeIfNull: false) final  String? description;
 final  Map<String, dynamic> _payload;
@override Map<String, dynamic> get payload {
  if (_payload is EqualUnmodifiableMapView) return _payload;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(_payload);
}



@override
Map<String, dynamic> toJson() {
  return _$CardRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardRequestModel&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.type, type) || other.type == type)&&(identical(other.description, description) || other.description == description)&&const DeepCollectionEquality().equals(other._payload, _payload));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,referenceId,type,description,const DeepCollectionEquality().hash(_payload));

@override
String toString() {
  return 'CardRequestModel._build(referenceId: $referenceId, type: $type, description: $description, payload: $payload)';
}


}




// dart format on
