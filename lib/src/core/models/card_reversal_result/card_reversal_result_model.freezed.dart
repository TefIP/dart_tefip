// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_reversal_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardReversalResultModel {

 String get transactionReferenceId; bool get alreadyReversed;
/// Create a copy of CardReversalResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardReversalResultModelCopyWith<CardReversalResultModel> get copyWith => _$CardReversalResultModelCopyWithImpl<CardReversalResultModel>(this as CardReversalResultModel, _$identity);

  /// Serializes this CardReversalResultModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardReversalResultModel&&(identical(other.transactionReferenceId, transactionReferenceId) || other.transactionReferenceId == transactionReferenceId)&&(identical(other.alreadyReversed, alreadyReversed) || other.alreadyReversed == alreadyReversed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionReferenceId,alreadyReversed);

@override
String toString() {
  return 'CardReversalResultModel(transactionReferenceId: $transactionReferenceId, alreadyReversed: $alreadyReversed)';
}


}

/// @nodoc
abstract mixin class $CardReversalResultModelCopyWith<$Res>  {
  factory $CardReversalResultModelCopyWith(CardReversalResultModel value, $Res Function(CardReversalResultModel) _then) = _$CardReversalResultModelCopyWithImpl;
@useResult
$Res call({
 String transactionReferenceId, bool alreadyReversed
});




}
/// @nodoc
class _$CardReversalResultModelCopyWithImpl<$Res>
    implements $CardReversalResultModelCopyWith<$Res> {
  _$CardReversalResultModelCopyWithImpl(this._self, this._then);

  final CardReversalResultModel _self;
  final $Res Function(CardReversalResultModel) _then;

/// Create a copy of CardReversalResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactionReferenceId = null,Object? alreadyReversed = null,}) {
  return _then(_self.copyWith(
transactionReferenceId: null == transactionReferenceId ? _self.transactionReferenceId : transactionReferenceId // ignore: cast_nullable_to_non_nullable
as String,alreadyReversed: null == alreadyReversed ? _self.alreadyReversed : alreadyReversed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [CardReversalResultModel].
extension CardReversalResultModelPatterns on CardReversalResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardReversalResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardReversalResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardReversalResultModel value)  $default,){
final _that = this;
switch (_that) {
case _CardReversalResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardReversalResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _CardReversalResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String transactionReferenceId,  bool alreadyReversed)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardReversalResultModel() when $default != null:
return $default(_that.transactionReferenceId,_that.alreadyReversed);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String transactionReferenceId,  bool alreadyReversed)  $default,) {final _that = this;
switch (_that) {
case _CardReversalResultModel():
return $default(_that.transactionReferenceId,_that.alreadyReversed);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String transactionReferenceId,  bool alreadyReversed)?  $default,) {final _that = this;
switch (_that) {
case _CardReversalResultModel() when $default != null:
return $default(_that.transactionReferenceId,_that.alreadyReversed);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardReversalResultModel implements CardReversalResultModel {
  const _CardReversalResultModel({required this.transactionReferenceId, this.alreadyReversed = false});
  factory _CardReversalResultModel.fromJson(Map<String, dynamic> json) => _$CardReversalResultModelFromJson(json);

@override final  String transactionReferenceId;
@override@JsonKey() final  bool alreadyReversed;

/// Create a copy of CardReversalResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardReversalResultModelCopyWith<_CardReversalResultModel> get copyWith => __$CardReversalResultModelCopyWithImpl<_CardReversalResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardReversalResultModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardReversalResultModel&&(identical(other.transactionReferenceId, transactionReferenceId) || other.transactionReferenceId == transactionReferenceId)&&(identical(other.alreadyReversed, alreadyReversed) || other.alreadyReversed == alreadyReversed));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionReferenceId,alreadyReversed);

@override
String toString() {
  return 'CardReversalResultModel(transactionReferenceId: $transactionReferenceId, alreadyReversed: $alreadyReversed)';
}


}

/// @nodoc
abstract mixin class _$CardReversalResultModelCopyWith<$Res> implements $CardReversalResultModelCopyWith<$Res> {
  factory _$CardReversalResultModelCopyWith(_CardReversalResultModel value, $Res Function(_CardReversalResultModel) _then) = __$CardReversalResultModelCopyWithImpl;
@override @useResult
$Res call({
 String transactionReferenceId, bool alreadyReversed
});




}
/// @nodoc
class __$CardReversalResultModelCopyWithImpl<$Res>
    implements _$CardReversalResultModelCopyWith<$Res> {
  __$CardReversalResultModelCopyWithImpl(this._self, this._then);

  final _CardReversalResultModel _self;
  final $Res Function(_CardReversalResultModel) _then;

/// Create a copy of CardReversalResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactionReferenceId = null,Object? alreadyReversed = null,}) {
  return _then(_CardReversalResultModel(
transactionReferenceId: null == transactionReferenceId ? _self.transactionReferenceId : transactionReferenceId // ignore: cast_nullable_to_non_nullable
as String,alreadyReversed: null == alreadyReversed ? _self.alreadyReversed : alreadyReversed // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
