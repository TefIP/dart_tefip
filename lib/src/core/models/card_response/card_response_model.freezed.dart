// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_response_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardResponseModel {

 String get id; String get referenceId;@JsonKey(unknownEnumValue: TefIPCardType.unknown) TefIPCardType get type;@JsonKey(unknownEnumValue: TefIPCardStatus.unknown) TefIPCardStatus get status; String? get description; double? get amount;@TefIPUnixDateTimeConverter() DateTime? get createdAt;@TefIPUnixDateTimeConverter() DateTime? get updatedAt; CardLastAttemptModel? get lastAttempt; CardResultModel? get result;
/// Create a copy of CardResponseModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardResponseModelCopyWith<CardResponseModel> get copyWith => _$CardResponseModelCopyWithImpl<CardResponseModel>(this as CardResponseModel, _$identity);

  /// Serializes this CardResponseModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.lastAttempt, lastAttempt) || other.lastAttempt == lastAttempt)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,referenceId,type,status,description,amount,createdAt,updatedAt,lastAttempt,result);

@override
String toString() {
  return 'CardResponseModel(id: $id, referenceId: $referenceId, type: $type, status: $status, description: $description, amount: $amount, createdAt: $createdAt, updatedAt: $updatedAt, lastAttempt: $lastAttempt, result: $result)';
}


}

/// @nodoc
abstract mixin class $CardResponseModelCopyWith<$Res>  {
  factory $CardResponseModelCopyWith(CardResponseModel value, $Res Function(CardResponseModel) _then) = _$CardResponseModelCopyWithImpl;
@useResult
$Res call({
 String id, String referenceId,@JsonKey(unknownEnumValue: TefIPCardType.unknown) TefIPCardType type,@JsonKey(unknownEnumValue: TefIPCardStatus.unknown) TefIPCardStatus status, String? description, double? amount,@TefIPUnixDateTimeConverter() DateTime? createdAt,@TefIPUnixDateTimeConverter() DateTime? updatedAt, CardLastAttemptModel? lastAttempt, CardResultModel? result
});


$CardLastAttemptModelCopyWith<$Res>? get lastAttempt;$CardResultModelCopyWith<$Res>? get result;

}
/// @nodoc
class _$CardResponseModelCopyWithImpl<$Res>
    implements $CardResponseModelCopyWith<$Res> {
  _$CardResponseModelCopyWithImpl(this._self, this._then);

  final CardResponseModel _self;
  final $Res Function(CardResponseModel) _then;

/// Create a copy of CardResponseModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? id = null,Object? referenceId = null,Object? type = null,Object? status = null,Object? description = freezed,Object? amount = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? lastAttempt = freezed,Object? result = freezed,}) {
  return _then(_self.copyWith(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,referenceId: null == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TefIPCardType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TefIPCardStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastAttempt: freezed == lastAttempt ? _self.lastAttempt : lastAttempt // ignore: cast_nullable_to_non_nullable
as CardLastAttemptModel?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as CardResultModel?,
  ));
}
/// Create a copy of CardResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardLastAttemptModelCopyWith<$Res>? get lastAttempt {
    if (_self.lastAttempt == null) {
    return null;
  }

  return $CardLastAttemptModelCopyWith<$Res>(_self.lastAttempt!, (value) {
    return _then(_self.copyWith(lastAttempt: value));
  });
}/// Create a copy of CardResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardResultModelCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $CardResultModelCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}


/// Adds pattern-matching-related methods to [CardResponseModel].
extension CardResponseModelPatterns on CardResponseModel {
/// A variant of `map` that fallback to returning `orElse`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardResponseModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardResponseModel() when $default != null:
return $default(_that);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// Callbacks receives the raw object, upcasted.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case final Subclass2 value:
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardResponseModel value)  $default,){
final _that = this;
switch (_that) {
case _CardResponseModel():
return $default(_that);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `map` that fallback to returning `null`.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case final Subclass value:
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardResponseModel value)?  $default,){
final _that = this;
switch (_that) {
case _CardResponseModel() when $default != null:
return $default(_that);case _:
  return null;

}
}
/// A variant of `when` that fallback to an `orElse` callback.
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return orElse();
/// }
/// ```

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String id,  String referenceId, @JsonKey(unknownEnumValue: TefIPCardType.unknown)  TefIPCardType type, @JsonKey(unknownEnumValue: TefIPCardStatus.unknown)  TefIPCardStatus status,  String? description,  double? amount, @TefIPUnixDateTimeConverter()  DateTime? createdAt, @TefIPUnixDateTimeConverter()  DateTime? updatedAt,  CardLastAttemptModel? lastAttempt,  CardResultModel? result)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardResponseModel() when $default != null:
return $default(_that.id,_that.referenceId,_that.type,_that.status,_that.description,_that.amount,_that.createdAt,_that.updatedAt,_that.lastAttempt,_that.result);case _:
  return orElse();

}
}
/// A `switch`-like method, using callbacks.
///
/// As opposed to `map`, this offers destructuring.
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case Subclass2(:final field2):
///     return ...;
/// }
/// ```

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String id,  String referenceId, @JsonKey(unknownEnumValue: TefIPCardType.unknown)  TefIPCardType type, @JsonKey(unknownEnumValue: TefIPCardStatus.unknown)  TefIPCardStatus status,  String? description,  double? amount, @TefIPUnixDateTimeConverter()  DateTime? createdAt, @TefIPUnixDateTimeConverter()  DateTime? updatedAt,  CardLastAttemptModel? lastAttempt,  CardResultModel? result)  $default,) {final _that = this;
switch (_that) {
case _CardResponseModel():
return $default(_that.id,_that.referenceId,_that.type,_that.status,_that.description,_that.amount,_that.createdAt,_that.updatedAt,_that.lastAttempt,_that.result);case _:
  throw StateError('Unexpected subclass');

}
}
/// A variant of `when` that fallback to returning `null`
///
/// It is equivalent to doing:
/// ```dart
/// switch (sealedClass) {
///   case Subclass(:final field):
///     return ...;
///   case _:
///     return null;
/// }
/// ```

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String id,  String referenceId, @JsonKey(unknownEnumValue: TefIPCardType.unknown)  TefIPCardType type, @JsonKey(unknownEnumValue: TefIPCardStatus.unknown)  TefIPCardStatus status,  String? description,  double? amount, @TefIPUnixDateTimeConverter()  DateTime? createdAt, @TefIPUnixDateTimeConverter()  DateTime? updatedAt,  CardLastAttemptModel? lastAttempt,  CardResultModel? result)?  $default,) {final _that = this;
switch (_that) {
case _CardResponseModel() when $default != null:
return $default(_that.id,_that.referenceId,_that.type,_that.status,_that.description,_that.amount,_that.createdAt,_that.updatedAt,_that.lastAttempt,_that.result);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardResponseModel implements CardResponseModel {
  const _CardResponseModel({required this.id, required this.referenceId, @JsonKey(unknownEnumValue: TefIPCardType.unknown) required this.type, @JsonKey(unknownEnumValue: TefIPCardStatus.unknown) required this.status, this.description, this.amount, @TefIPUnixDateTimeConverter() this.createdAt, @TefIPUnixDateTimeConverter() this.updatedAt, this.lastAttempt, this.result});
  factory _CardResponseModel.fromJson(Map<String, dynamic> json) => _$CardResponseModelFromJson(json);

@override final  String id;
@override final  String referenceId;
@override@JsonKey(unknownEnumValue: TefIPCardType.unknown) final  TefIPCardType type;
@override@JsonKey(unknownEnumValue: TefIPCardStatus.unknown) final  TefIPCardStatus status;
@override final  String? description;
@override final  double? amount;
@override@TefIPUnixDateTimeConverter() final  DateTime? createdAt;
@override@TefIPUnixDateTimeConverter() final  DateTime? updatedAt;
@override final  CardLastAttemptModel? lastAttempt;
@override final  CardResultModel? result;

/// Create a copy of CardResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardResponseModelCopyWith<_CardResponseModel> get copyWith => __$CardResponseModelCopyWithImpl<_CardResponseModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardResponseModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardResponseModel&&(identical(other.id, id) || other.id == id)&&(identical(other.referenceId, referenceId) || other.referenceId == referenceId)&&(identical(other.type, type) || other.type == type)&&(identical(other.status, status) || other.status == status)&&(identical(other.description, description) || other.description == description)&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.createdAt, createdAt) || other.createdAt == createdAt)&&(identical(other.updatedAt, updatedAt) || other.updatedAt == updatedAt)&&(identical(other.lastAttempt, lastAttempt) || other.lastAttempt == lastAttempt)&&(identical(other.result, result) || other.result == result));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,id,referenceId,type,status,description,amount,createdAt,updatedAt,lastAttempt,result);

@override
String toString() {
  return 'CardResponseModel(id: $id, referenceId: $referenceId, type: $type, status: $status, description: $description, amount: $amount, createdAt: $createdAt, updatedAt: $updatedAt, lastAttempt: $lastAttempt, result: $result)';
}


}

/// @nodoc
abstract mixin class _$CardResponseModelCopyWith<$Res> implements $CardResponseModelCopyWith<$Res> {
  factory _$CardResponseModelCopyWith(_CardResponseModel value, $Res Function(_CardResponseModel) _then) = __$CardResponseModelCopyWithImpl;
@override @useResult
$Res call({
 String id, String referenceId,@JsonKey(unknownEnumValue: TefIPCardType.unknown) TefIPCardType type,@JsonKey(unknownEnumValue: TefIPCardStatus.unknown) TefIPCardStatus status, String? description, double? amount,@TefIPUnixDateTimeConverter() DateTime? createdAt,@TefIPUnixDateTimeConverter() DateTime? updatedAt, CardLastAttemptModel? lastAttempt, CardResultModel? result
});


@override $CardLastAttemptModelCopyWith<$Res>? get lastAttempt;@override $CardResultModelCopyWith<$Res>? get result;

}
/// @nodoc
class __$CardResponseModelCopyWithImpl<$Res>
    implements _$CardResponseModelCopyWith<$Res> {
  __$CardResponseModelCopyWithImpl(this._self, this._then);

  final _CardResponseModel _self;
  final $Res Function(_CardResponseModel) _then;

/// Create a copy of CardResponseModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? id = null,Object? referenceId = null,Object? type = null,Object? status = null,Object? description = freezed,Object? amount = freezed,Object? createdAt = freezed,Object? updatedAt = freezed,Object? lastAttempt = freezed,Object? result = freezed,}) {
  return _then(_CardResponseModel(
id: null == id ? _self.id : id // ignore: cast_nullable_to_non_nullable
as String,referenceId: null == referenceId ? _self.referenceId : referenceId // ignore: cast_nullable_to_non_nullable
as String,type: null == type ? _self.type : type // ignore: cast_nullable_to_non_nullable
as TefIPCardType,status: null == status ? _self.status : status // ignore: cast_nullable_to_non_nullable
as TefIPCardStatus,description: freezed == description ? _self.description : description // ignore: cast_nullable_to_non_nullable
as String?,amount: freezed == amount ? _self.amount : amount // ignore: cast_nullable_to_non_nullable
as double?,createdAt: freezed == createdAt ? _self.createdAt : createdAt // ignore: cast_nullable_to_non_nullable
as DateTime?,updatedAt: freezed == updatedAt ? _self.updatedAt : updatedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,lastAttempt: freezed == lastAttempt ? _self.lastAttempt : lastAttempt // ignore: cast_nullable_to_non_nullable
as CardLastAttemptModel?,result: freezed == result ? _self.result : result // ignore: cast_nullable_to_non_nullable
as CardResultModel?,
  ));
}

/// Create a copy of CardResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardLastAttemptModelCopyWith<$Res>? get lastAttempt {
    if (_self.lastAttempt == null) {
    return null;
  }

  return $CardLastAttemptModelCopyWith<$Res>(_self.lastAttempt!, (value) {
    return _then(_self.copyWith(lastAttempt: value));
  });
}/// Create a copy of CardResponseModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardResultModelCopyWith<$Res>? get result {
    if (_self.result == null) {
    return null;
  }

  return $CardResultModelCopyWith<$Res>(_self.result!, (value) {
    return _then(_self.copyWith(result: value));
  });
}
}

// dart format on
