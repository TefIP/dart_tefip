// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_last_attempt_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardLastAttemptModel {

 String get attemptId;@JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown) TefIPCardAttemptOutcome get outcome; String? get message;@TefIPUnixDateTimeConverter() DateTime? get finishedAt;
/// Create a copy of CardLastAttemptModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardLastAttemptModelCopyWith<CardLastAttemptModel> get copyWith => _$CardLastAttemptModelCopyWithImpl<CardLastAttemptModel>(this as CardLastAttemptModel, _$identity);

  /// Serializes this CardLastAttemptModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardLastAttemptModel&&(identical(other.attemptId, attemptId) || other.attemptId == attemptId)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.message, message) || other.message == message)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptId,outcome,message,finishedAt);

@override
String toString() {
  return 'CardLastAttemptModel(attemptId: $attemptId, outcome: $outcome, message: $message, finishedAt: $finishedAt)';
}


}

/// @nodoc
abstract mixin class $CardLastAttemptModelCopyWith<$Res>  {
  factory $CardLastAttemptModelCopyWith(CardLastAttemptModel value, $Res Function(CardLastAttemptModel) _then) = _$CardLastAttemptModelCopyWithImpl;
@useResult
$Res call({
 String attemptId,@JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown) TefIPCardAttemptOutcome outcome, String? message,@TefIPUnixDateTimeConverter() DateTime? finishedAt
});




}
/// @nodoc
class _$CardLastAttemptModelCopyWithImpl<$Res>
    implements $CardLastAttemptModelCopyWith<$Res> {
  _$CardLastAttemptModelCopyWithImpl(this._self, this._then);

  final CardLastAttemptModel _self;
  final $Res Function(CardLastAttemptModel) _then;

/// Create a copy of CardLastAttemptModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? attemptId = null,Object? outcome = null,Object? message = freezed,Object? finishedAt = freezed,}) {
  return _then(_self.copyWith(
attemptId: null == attemptId ? _self.attemptId : attemptId // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as TefIPCardAttemptOutcome,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}

}


/// Adds pattern-matching-related methods to [CardLastAttemptModel].
extension CardLastAttemptModelPatterns on CardLastAttemptModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardLastAttemptModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardLastAttemptModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardLastAttemptModel value)  $default,){
final _that = this;
switch (_that) {
case _CardLastAttemptModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardLastAttemptModel value)?  $default,){
final _that = this;
switch (_that) {
case _CardLastAttemptModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String attemptId, @JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown)  TefIPCardAttemptOutcome outcome,  String? message, @TefIPUnixDateTimeConverter()  DateTime? finishedAt)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardLastAttemptModel() when $default != null:
return $default(_that.attemptId,_that.outcome,_that.message,_that.finishedAt);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String attemptId, @JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown)  TefIPCardAttemptOutcome outcome,  String? message, @TefIPUnixDateTimeConverter()  DateTime? finishedAt)  $default,) {final _that = this;
switch (_that) {
case _CardLastAttemptModel():
return $default(_that.attemptId,_that.outcome,_that.message,_that.finishedAt);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String attemptId, @JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown)  TefIPCardAttemptOutcome outcome,  String? message, @TefIPUnixDateTimeConverter()  DateTime? finishedAt)?  $default,) {final _that = this;
switch (_that) {
case _CardLastAttemptModel() when $default != null:
return $default(_that.attemptId,_that.outcome,_that.message,_that.finishedAt);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardLastAttemptModel implements CardLastAttemptModel {
  const _CardLastAttemptModel({required this.attemptId, @JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown) required this.outcome, this.message, @TefIPUnixDateTimeConverter() this.finishedAt});
  factory _CardLastAttemptModel.fromJson(Map<String, dynamic> json) => _$CardLastAttemptModelFromJson(json);

@override final  String attemptId;
@override@JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown) final  TefIPCardAttemptOutcome outcome;
@override final  String? message;
@override@TefIPUnixDateTimeConverter() final  DateTime? finishedAt;

/// Create a copy of CardLastAttemptModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardLastAttemptModelCopyWith<_CardLastAttemptModel> get copyWith => __$CardLastAttemptModelCopyWithImpl<_CardLastAttemptModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardLastAttemptModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardLastAttemptModel&&(identical(other.attemptId, attemptId) || other.attemptId == attemptId)&&(identical(other.outcome, outcome) || other.outcome == outcome)&&(identical(other.message, message) || other.message == message)&&(identical(other.finishedAt, finishedAt) || other.finishedAt == finishedAt));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,attemptId,outcome,message,finishedAt);

@override
String toString() {
  return 'CardLastAttemptModel(attemptId: $attemptId, outcome: $outcome, message: $message, finishedAt: $finishedAt)';
}


}

/// @nodoc
abstract mixin class _$CardLastAttemptModelCopyWith<$Res> implements $CardLastAttemptModelCopyWith<$Res> {
  factory _$CardLastAttemptModelCopyWith(_CardLastAttemptModel value, $Res Function(_CardLastAttemptModel) _then) = __$CardLastAttemptModelCopyWithImpl;
@override @useResult
$Res call({
 String attemptId,@JsonKey(unknownEnumValue: TefIPCardAttemptOutcome.unknown) TefIPCardAttemptOutcome outcome, String? message,@TefIPUnixDateTimeConverter() DateTime? finishedAt
});




}
/// @nodoc
class __$CardLastAttemptModelCopyWithImpl<$Res>
    implements _$CardLastAttemptModelCopyWith<$Res> {
  __$CardLastAttemptModelCopyWithImpl(this._self, this._then);

  final _CardLastAttemptModel _self;
  final $Res Function(_CardLastAttemptModel) _then;

/// Create a copy of CardLastAttemptModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? attemptId = null,Object? outcome = null,Object? message = freezed,Object? finishedAt = freezed,}) {
  return _then(_CardLastAttemptModel(
attemptId: null == attemptId ? _self.attemptId : attemptId // ignore: cast_nullable_to_non_nullable
as String,outcome: null == outcome ? _self.outcome : outcome // ignore: cast_nullable_to_non_nullable
as TefIPCardAttemptOutcome,message: freezed == message ? _self.message : message // ignore: cast_nullable_to_non_nullable
as String?,finishedAt: freezed == finishedAt ? _self.finishedAt : finishedAt // ignore: cast_nullable_to_non_nullable
as DateTime?,
  ));
}


}

// dart format on
