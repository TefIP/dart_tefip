// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_charge_result_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$CardChargeResultModel {

 String get transactionReferenceId; double get chargedTotal; List<String> get groupCardIds; List<String> get groupReferenceIds; String? get nsu; String? get cAut; String? get tBand; String? get tPag; String? get acquirer; int get installments; TefIPInstallmentType get installmentType;
/// Create a copy of CardChargeResultModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CardChargeResultModelCopyWith<CardChargeResultModel> get copyWith => _$CardChargeResultModelCopyWithImpl<CardChargeResultModel>(this as CardChargeResultModel, _$identity);

  /// Serializes this CardChargeResultModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardChargeResultModel&&(identical(other.transactionReferenceId, transactionReferenceId) || other.transactionReferenceId == transactionReferenceId)&&(identical(other.chargedTotal, chargedTotal) || other.chargedTotal == chargedTotal)&&const DeepCollectionEquality().equals(other.groupCardIds, groupCardIds)&&const DeepCollectionEquality().equals(other.groupReferenceIds, groupReferenceIds)&&(identical(other.nsu, nsu) || other.nsu == nsu)&&(identical(other.cAut, cAut) || other.cAut == cAut)&&(identical(other.tBand, tBand) || other.tBand == tBand)&&(identical(other.tPag, tPag) || other.tPag == tPag)&&(identical(other.acquirer, acquirer) || other.acquirer == acquirer)&&(identical(other.installments, installments) || other.installments == installments)&&(identical(other.installmentType, installmentType) || other.installmentType == installmentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionReferenceId,chargedTotal,const DeepCollectionEquality().hash(groupCardIds),const DeepCollectionEquality().hash(groupReferenceIds),nsu,cAut,tBand,tPag,acquirer,installments,installmentType);

@override
String toString() {
  return 'CardChargeResultModel(transactionReferenceId: $transactionReferenceId, chargedTotal: $chargedTotal, groupCardIds: $groupCardIds, groupReferenceIds: $groupReferenceIds, nsu: $nsu, cAut: $cAut, tBand: $tBand, tPag: $tPag, acquirer: $acquirer, installments: $installments, installmentType: $installmentType)';
}


}

/// @nodoc
abstract mixin class $CardChargeResultModelCopyWith<$Res>  {
  factory $CardChargeResultModelCopyWith(CardChargeResultModel value, $Res Function(CardChargeResultModel) _then) = _$CardChargeResultModelCopyWithImpl;
@useResult
$Res call({
 String transactionReferenceId, double chargedTotal, List<String> groupCardIds, List<String> groupReferenceIds, String? nsu, String? cAut, String? tBand, String? tPag, String? acquirer, int installments, TefIPInstallmentType installmentType
});




}
/// @nodoc
class _$CardChargeResultModelCopyWithImpl<$Res>
    implements $CardChargeResultModelCopyWith<$Res> {
  _$CardChargeResultModelCopyWithImpl(this._self, this._then);

  final CardChargeResultModel _self;
  final $Res Function(CardChargeResultModel) _then;

/// Create a copy of CardChargeResultModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? transactionReferenceId = null,Object? chargedTotal = null,Object? groupCardIds = null,Object? groupReferenceIds = null,Object? nsu = freezed,Object? cAut = freezed,Object? tBand = freezed,Object? tPag = freezed,Object? acquirer = freezed,Object? installments = null,Object? installmentType = null,}) {
  return _then(_self.copyWith(
transactionReferenceId: null == transactionReferenceId ? _self.transactionReferenceId : transactionReferenceId // ignore: cast_nullable_to_non_nullable
as String,chargedTotal: null == chargedTotal ? _self.chargedTotal : chargedTotal // ignore: cast_nullable_to_non_nullable
as double,groupCardIds: null == groupCardIds ? _self.groupCardIds : groupCardIds // ignore: cast_nullable_to_non_nullable
as List<String>,groupReferenceIds: null == groupReferenceIds ? _self.groupReferenceIds : groupReferenceIds // ignore: cast_nullable_to_non_nullable
as List<String>,nsu: freezed == nsu ? _self.nsu : nsu // ignore: cast_nullable_to_non_nullable
as String?,cAut: freezed == cAut ? _self.cAut : cAut // ignore: cast_nullable_to_non_nullable
as String?,tBand: freezed == tBand ? _self.tBand : tBand // ignore: cast_nullable_to_non_nullable
as String?,tPag: freezed == tPag ? _self.tPag : tPag // ignore: cast_nullable_to_non_nullable
as String?,acquirer: freezed == acquirer ? _self.acquirer : acquirer // ignore: cast_nullable_to_non_nullable
as String?,installments: null == installments ? _self.installments : installments // ignore: cast_nullable_to_non_nullable
as int,installmentType: null == installmentType ? _self.installmentType : installmentType // ignore: cast_nullable_to_non_nullable
as TefIPInstallmentType,
  ));
}

}


/// Adds pattern-matching-related methods to [CardChargeResultModel].
extension CardChargeResultModelPatterns on CardChargeResultModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardChargeResultModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardChargeResultModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardChargeResultModel value)  $default,){
final _that = this;
switch (_that) {
case _CardChargeResultModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardChargeResultModel value)?  $default,){
final _that = this;
switch (_that) {
case _CardChargeResultModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String transactionReferenceId,  double chargedTotal,  List<String> groupCardIds,  List<String> groupReferenceIds,  String? nsu,  String? cAut,  String? tBand,  String? tPag,  String? acquirer,  int installments,  TefIPInstallmentType installmentType)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardChargeResultModel() when $default != null:
return $default(_that.transactionReferenceId,_that.chargedTotal,_that.groupCardIds,_that.groupReferenceIds,_that.nsu,_that.cAut,_that.tBand,_that.tPag,_that.acquirer,_that.installments,_that.installmentType);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String transactionReferenceId,  double chargedTotal,  List<String> groupCardIds,  List<String> groupReferenceIds,  String? nsu,  String? cAut,  String? tBand,  String? tPag,  String? acquirer,  int installments,  TefIPInstallmentType installmentType)  $default,) {final _that = this;
switch (_that) {
case _CardChargeResultModel():
return $default(_that.transactionReferenceId,_that.chargedTotal,_that.groupCardIds,_that.groupReferenceIds,_that.nsu,_that.cAut,_that.tBand,_that.tPag,_that.acquirer,_that.installments,_that.installmentType);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String transactionReferenceId,  double chargedTotal,  List<String> groupCardIds,  List<String> groupReferenceIds,  String? nsu,  String? cAut,  String? tBand,  String? tPag,  String? acquirer,  int installments,  TefIPInstallmentType installmentType)?  $default,) {final _that = this;
switch (_that) {
case _CardChargeResultModel() when $default != null:
return $default(_that.transactionReferenceId,_that.chargedTotal,_that.groupCardIds,_that.groupReferenceIds,_that.nsu,_that.cAut,_that.tBand,_that.tPag,_that.acquirer,_that.installments,_that.installmentType);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _CardChargeResultModel implements CardChargeResultModel {
  const _CardChargeResultModel({required this.transactionReferenceId, required this.chargedTotal, final  List<String> groupCardIds = const [], final  List<String> groupReferenceIds = const [], this.nsu, this.cAut, this.tBand, this.tPag, this.acquirer, this.installments = 1, this.installmentType = TefIPInstallmentType.single}): _groupCardIds = groupCardIds,_groupReferenceIds = groupReferenceIds;
  factory _CardChargeResultModel.fromJson(Map<String, dynamic> json) => _$CardChargeResultModelFromJson(json);

@override final  String transactionReferenceId;
@override final  double chargedTotal;
 final  List<String> _groupCardIds;
@override@JsonKey() List<String> get groupCardIds {
  if (_groupCardIds is EqualUnmodifiableListView) return _groupCardIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groupCardIds);
}

 final  List<String> _groupReferenceIds;
@override@JsonKey() List<String> get groupReferenceIds {
  if (_groupReferenceIds is EqualUnmodifiableListView) return _groupReferenceIds;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_groupReferenceIds);
}

@override final  String? nsu;
@override final  String? cAut;
@override final  String? tBand;
@override final  String? tPag;
@override final  String? acquirer;
@override@JsonKey() final  int installments;
@override@JsonKey() final  TefIPInstallmentType installmentType;

/// Create a copy of CardChargeResultModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CardChargeResultModelCopyWith<_CardChargeResultModel> get copyWith => __$CardChargeResultModelCopyWithImpl<_CardChargeResultModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$CardChargeResultModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardChargeResultModel&&(identical(other.transactionReferenceId, transactionReferenceId) || other.transactionReferenceId == transactionReferenceId)&&(identical(other.chargedTotal, chargedTotal) || other.chargedTotal == chargedTotal)&&const DeepCollectionEquality().equals(other._groupCardIds, _groupCardIds)&&const DeepCollectionEquality().equals(other._groupReferenceIds, _groupReferenceIds)&&(identical(other.nsu, nsu) || other.nsu == nsu)&&(identical(other.cAut, cAut) || other.cAut == cAut)&&(identical(other.tBand, tBand) || other.tBand == tBand)&&(identical(other.tPag, tPag) || other.tPag == tPag)&&(identical(other.acquirer, acquirer) || other.acquirer == acquirer)&&(identical(other.installments, installments) || other.installments == installments)&&(identical(other.installmentType, installmentType) || other.installmentType == installmentType));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,transactionReferenceId,chargedTotal,const DeepCollectionEquality().hash(_groupCardIds),const DeepCollectionEquality().hash(_groupReferenceIds),nsu,cAut,tBand,tPag,acquirer,installments,installmentType);

@override
String toString() {
  return 'CardChargeResultModel(transactionReferenceId: $transactionReferenceId, chargedTotal: $chargedTotal, groupCardIds: $groupCardIds, groupReferenceIds: $groupReferenceIds, nsu: $nsu, cAut: $cAut, tBand: $tBand, tPag: $tPag, acquirer: $acquirer, installments: $installments, installmentType: $installmentType)';
}


}

/// @nodoc
abstract mixin class _$CardChargeResultModelCopyWith<$Res> implements $CardChargeResultModelCopyWith<$Res> {
  factory _$CardChargeResultModelCopyWith(_CardChargeResultModel value, $Res Function(_CardChargeResultModel) _then) = __$CardChargeResultModelCopyWithImpl;
@override @useResult
$Res call({
 String transactionReferenceId, double chargedTotal, List<String> groupCardIds, List<String> groupReferenceIds, String? nsu, String? cAut, String? tBand, String? tPag, String? acquirer, int installments, TefIPInstallmentType installmentType
});




}
/// @nodoc
class __$CardChargeResultModelCopyWithImpl<$Res>
    implements _$CardChargeResultModelCopyWith<$Res> {
  __$CardChargeResultModelCopyWithImpl(this._self, this._then);

  final _CardChargeResultModel _self;
  final $Res Function(_CardChargeResultModel) _then;

/// Create a copy of CardChargeResultModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? transactionReferenceId = null,Object? chargedTotal = null,Object? groupCardIds = null,Object? groupReferenceIds = null,Object? nsu = freezed,Object? cAut = freezed,Object? tBand = freezed,Object? tPag = freezed,Object? acquirer = freezed,Object? installments = null,Object? installmentType = null,}) {
  return _then(_CardChargeResultModel(
transactionReferenceId: null == transactionReferenceId ? _self.transactionReferenceId : transactionReferenceId // ignore: cast_nullable_to_non_nullable
as String,chargedTotal: null == chargedTotal ? _self.chargedTotal : chargedTotal // ignore: cast_nullable_to_non_nullable
as double,groupCardIds: null == groupCardIds ? _self._groupCardIds : groupCardIds // ignore: cast_nullable_to_non_nullable
as List<String>,groupReferenceIds: null == groupReferenceIds ? _self._groupReferenceIds : groupReferenceIds // ignore: cast_nullable_to_non_nullable
as List<String>,nsu: freezed == nsu ? _self.nsu : nsu // ignore: cast_nullable_to_non_nullable
as String?,cAut: freezed == cAut ? _self.cAut : cAut // ignore: cast_nullable_to_non_nullable
as String?,tBand: freezed == tBand ? _self.tBand : tBand // ignore: cast_nullable_to_non_nullable
as String?,tPag: freezed == tPag ? _self.tPag : tPag // ignore: cast_nullable_to_non_nullable
as String?,acquirer: freezed == acquirer ? _self.acquirer : acquirer // ignore: cast_nullable_to_non_nullable
as String?,installments: null == installments ? _self.installments : installments // ignore: cast_nullable_to_non_nullable
as int,installmentType: null == installmentType ? _self.installmentType : installmentType // ignore: cast_nullable_to_non_nullable
as TefIPInstallmentType,
  ));
}


}

// dart format on
