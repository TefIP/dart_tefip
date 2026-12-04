// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardResultModel {

 CardChargeResultModel? get charge; CardReversalResultModel? get reversal; List<AnswerModel>? get answers; bool? get resolvedExternally;
/// Create a copy of CardResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardResultModelCopyWith<CardResultModel> get copyWith => _$CardResultModelCopyWithImpl<CardResultModel>(this as CardResultModel, _$identity);

  /// Serializes this CardResultModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardResultModel&&(identical(other.charge, charge) || other.charge == charge)&&(identical(other.reversal, reversal) || other.reversal == reversal)&&const DeepCollectionEquality().equals(other.answers, answers)&&(identical(other.resolvedExternally, resolvedExternally) || other.resolvedExternally == resolvedExternally));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,charge,reversal,const DeepCollectionEquality().hash(answers),resolvedExternally);

@override
String toString() {
  return 'CardResultModel(charge: $charge, reversal: $reversal, answers: $answers, resolvedExternally: $resolvedExternally)';
}


}

/// @nodoc
abstract mixin class $CardResultModelCopyWith<$Res>  {
  factory $CardResultModelCopyWith(CardResultModel value, $Res Function(CardResultModel) _then) = _$CardResultModelCopyWithImpl;
@useResult
$Res call({
 CardChargeResultModel? charge, CardReversalResultModel? reversal, List<AnswerModel>? answers, bool? resolvedExternally
});


$CardChargeResultModelCopyWith<$Res>? get charge;$CardReversalResultModelCopyWith<$Res>? get reversal;

}
/// @nodoc
class _$CardResultModelCopyWithImpl<$Res>
    implements $CardResultModelCopyWith<$Res> {
  _$CardResultModelCopyWithImpl(this._self, this._then);

  final CardResultModel _self;
  final $Res Function(CardResultModel) _then;

/// Create a copy of CardResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? charge = freezed,Object? reversal = freezed,Object? answers = freezed,Object? resolvedExternally = freezed,}) {
  return _then(_self.copyWith(
charge: freezed == charge ? _self.charge : charge // ignore: cast_nullable_to_non_nullable
as CardChargeResultModel?,reversal: freezed == reversal ? _self.reversal : reversal // ignore: cast_nullable_to_non_nullable
as CardReversalResultModel?,answers: freezed == answers ? _self.answers : answers // ignore: cast_nullable_to_non_nullable
as List<AnswerModel>?,resolvedExternally: freezed == resolvedExternally ? _self.resolvedExternally : resolvedExternally // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}
/// Create a copy of CardResultModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardChargeResultModelCopyWith<$Res>? get charge {
    if (_self.charge == null) {
    return null;
  }

  return $CardChargeResultModelCopyWith<$Res>(_self.charge!, (value) {
    return _then(_self.copyWith(charge: value));
  });
}/// Create a copy of CardResultModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardReversalResultModelCopyWith<$Res>? get reversal {
    if (_self.reversal == null) {
    return null;
  }

  return $CardReversalResultModelCopyWith<$Res>(_self.reversal!, (value) {
    return _then(_self.copyWith(reversal: value));
  });
}
}


/// Adds pattern-matching-related methods to [CardResultModel].
extension CardResultModelPatterns on CardResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardResultModel value)  $default,){
final _that = this;
switch (_that) {
case _CardResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _CardResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( CardChargeResultModel? charge,  CardReversalResultModel? reversal,  List<AnswerModel>? answers,  bool? resolvedExternally)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardResultModel() when $default != null:
return $default(_that.charge,_that.reversal,_that.answers,_that.resolvedExternally);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( CardChargeResultModel? charge,  CardReversalResultModel? reversal,  List<AnswerModel>? answers,  bool? resolvedExternally)  $default,) {final _that = this;
switch (_that) {
case _CardResultModel():
return $default(_that.charge,_that.reversal,_that.answers,_that.resolvedExternally);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( CardChargeResultModel? charge,  CardReversalResultModel? reversal,  List<AnswerModel>? answers,  bool? resolvedExternally)?  $default,) {final _that = this;
switch (_that) {
case _CardResultModel() when $default != null:
return $default(_that.charge,_that.reversal,_that.answers,_that.resolvedExternally);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardResultModel implements CardResultModel {
  const _CardResultModel({this.charge, this.reversal, final  List<AnswerModel>? answers, this.resolvedExternally}): _answers = answers;
  factory _CardResultModel.fromJson(Map<String, dynamic> json) => _$CardResultModelFromJson(json);

@override final  CardChargeResultModel? charge;
@override final  CardReversalResultModel? reversal;
 final  List<AnswerModel>? _answers;
@override List<AnswerModel>? get answers {
  final value = _answers;
  if (value == null) return null;
  if (_answers is EqualUnmodifiableListView) return _answers;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(value);
}

@override final  bool? resolvedExternally;

/// Create a copy of CardResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardResultModelCopyWith<_CardResultModel> get copyWith => __$CardResultModelCopyWithImpl<_CardResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardResultModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardResultModel&&(identical(other.charge, charge) || other.charge == charge)&&(identical(other.reversal, reversal) || other.reversal == reversal)&&const DeepCollectionEquality().equals(other._answers, _answers)&&(identical(other.resolvedExternally, resolvedExternally) || other.resolvedExternally == resolvedExternally));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,charge,reversal,const DeepCollectionEquality().hash(_answers),resolvedExternally);

@override
String toString() {
  return 'CardResultModel(charge: $charge, reversal: $reversal, answers: $answers, resolvedExternally: $resolvedExternally)';
}


}

/// @nodoc
abstract mixin class _$CardResultModelCopyWith<$Res> implements $CardResultModelCopyWith<$Res> {
  factory _$CardResultModelCopyWith(_CardResultModel value, $Res Function(_CardResultModel) _then) = __$CardResultModelCopyWithImpl;
@override @useResult
$Res call({
 CardChargeResultModel? charge, CardReversalResultModel? reversal, List<AnswerModel>? answers, bool? resolvedExternally
});


@override $CardChargeResultModelCopyWith<$Res>? get charge;@override $CardReversalResultModelCopyWith<$Res>? get reversal;

}
/// @nodoc
class __$CardResultModelCopyWithImpl<$Res>
    implements _$CardResultModelCopyWith<$Res> {
  __$CardResultModelCopyWithImpl(this._self, this._then);

  final _CardResultModel _self;
  final $Res Function(_CardResultModel) _then;

/// Create a copy of CardResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? charge = freezed,Object? reversal = freezed,Object? answers = freezed,Object? resolvedExternally = freezed,}) {
  return _then(_CardResultModel(
charge: freezed == charge ? _self.charge : charge // ignore: cast_nullable_to_non_nullable
as CardChargeResultModel?,reversal: freezed == reversal ? _self.reversal : reversal // ignore: cast_nullable_to_non_nullable
as CardReversalResultModel?,answers: freezed == answers ? _self._answers : answers // ignore: cast_nullable_to_non_nullable
as List<AnswerModel>?,resolvedExternally: freezed == resolvedExternally ? _self.resolvedExternally : resolvedExternally // ignore: cast_nullable_to_non_nullable
as bool?,
  ));
}

/// Create a copy of CardResultModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardChargeResultModelCopyWith<$Res>? get charge {
    if (_self.charge == null) {
    return null;
  }

  return $CardChargeResultModelCopyWith<$Res>(_self.charge!, (value) {
    return _then(_self.copyWith(charge: value));
  });
}/// Create a copy of CardResultModel
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$CardReversalResultModelCopyWith<$Res>? get reversal {
    if (_self.reversal == null) {
    return null;
  }

  return $CardReversalResultModelCopyWith<$Res>(_self.reversal!, (value) {
    return _then(_self.copyWith(reversal: value));
  });
}
}

// dart format on
