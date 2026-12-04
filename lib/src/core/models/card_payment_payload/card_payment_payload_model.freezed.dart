// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'card_payment_payload_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CardPaymentPayloadModel {

 double get amount;@JsonKey(name: 'tPag', includeIfNull: false) TefIPCardPaymentType? get type; int get installments; TefIPInstallmentType get installmentType;@JsonKey(includeIfNull: false)@TefIPDetailsConverter() Map<String, dynamic>? get details;

  /// Serializes this CardPaymentPayloadModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CardPaymentPayloadModel&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type)&&(identical(other.installments, installments) || other.installments == installments)&&(identical(other.installmentType, installmentType) || other.installmentType == installmentType)&&const DeepCollectionEquality().equals(other.details, details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,type,installments,installmentType,const DeepCollectionEquality().hash(details));

@override
String toString() {
  return 'CardPaymentPayloadModel(amount: $amount, type: $type, installments: $installments, installmentType: $installmentType, details: $details)';
}


}




/// Adds pattern-matching-related methods to [CardPaymentPayloadModel].
extension CardPaymentPayloadModelPatterns on CardPaymentPayloadModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CardPaymentPayloadModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CardPaymentPayloadModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CardPaymentPayloadModel value)  $default,){
final _that = this;
switch (_that) {
case _CardPaymentPayloadModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CardPaymentPayloadModel value)?  $default,){
final _that = this;
switch (_that) {
case _CardPaymentPayloadModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( double amount, @JsonKey(name: 'tPag', includeIfNull: false)  TefIPCardPaymentType? type,  int installments,  TefIPInstallmentType installmentType, @JsonKey(includeIfNull: false)@TefIPDetailsConverter()  Map<String, dynamic>? details)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CardPaymentPayloadModel() when $default != null:
return $default(_that.amount,_that.type,_that.installments,_that.installmentType,_that.details);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( double amount, @JsonKey(name: 'tPag', includeIfNull: false)  TefIPCardPaymentType? type,  int installments,  TefIPInstallmentType installmentType, @JsonKey(includeIfNull: false)@TefIPDetailsConverter()  Map<String, dynamic>? details)  $default,) {final _that = this;
switch (_that) {
case _CardPaymentPayloadModel():
return $default(_that.amount,_that.type,_that.installments,_that.installmentType,_that.details);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( double amount, @JsonKey(name: 'tPag', includeIfNull: false)  TefIPCardPaymentType? type,  int installments,  TefIPInstallmentType installmentType, @JsonKey(includeIfNull: false)@TefIPDetailsConverter()  Map<String, dynamic>? details)?  $default,) {final _that = this;
switch (_that) {
case _CardPaymentPayloadModel() when $default != null:
return $default(_that.amount,_that.type,_that.installments,_that.installmentType,_that.details);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable(createFactory: false)

class _CardPaymentPayloadModel implements CardPaymentPayloadModel {
  const _CardPaymentPayloadModel({required this.amount, @JsonKey(name: 'tPag', includeIfNull: false) this.type, this.installments = 1, this.installmentType = TefIPInstallmentType.single, @JsonKey(includeIfNull: false)@TefIPDetailsConverter() final  Map<String, dynamic>? details}): _details = details;
  

@override final  double amount;
@override@JsonKey(name: 'tPag', includeIfNull: false) final  TefIPCardPaymentType? type;
@override@JsonKey() final  int installments;
@override@JsonKey() final  TefIPInstallmentType installmentType;
 final  Map<String, dynamic>? _details;
@override@JsonKey(includeIfNull: false)@TefIPDetailsConverter() Map<String, dynamic>? get details {
  final value = _details;
  if (value == null) return null;
  if (_details is EqualUnmodifiableMapView) return _details;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableMapView(value);
}



@override
Map<String, dynamic> toJson() {
  return _$CardPaymentPayloadModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CardPaymentPayloadModel&&(identical(other.amount, amount) || other.amount == amount)&&(identical(other.type, type) || other.type == type)&&(identical(other.installments, installments) || other.installments == installments)&&(identical(other.installmentType, installmentType) || other.installmentType == installmentType)&&const DeepCollectionEquality().equals(other._details, _details));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,amount,type,installments,installmentType,const DeepCollectionEquality().hash(_details));

@override
String toString() {
  return 'CardPaymentPayloadModel(amount: $amount, type: $type, installments: $installments, installmentType: $installmentType, details: $details)';
}


}




// dart format on
