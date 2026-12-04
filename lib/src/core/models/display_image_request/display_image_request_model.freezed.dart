// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'display_image_request_model.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$DisplayImageRequestModel {

 String get image; bool get showCloseButton;
/// Create a copy of DisplayImageRequestModel
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$DisplayImageRequestModelCopyWith<DisplayImageRequestModel> get copyWith => _$DisplayImageRequestModelCopyWithImpl<DisplayImageRequestModel>(this as DisplayImageRequestModel, _$identity);

  /// Serializes this DisplayImageRequestModel to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is DisplayImageRequestModel&&(identical(other.image, image) || other.image == image)&&(identical(other.showCloseButton, showCloseButton) || other.showCloseButton == showCloseButton));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,image,showCloseButton);

@override
String toString() {
  return 'DisplayImageRequestModel(image: $image, showCloseButton: $showCloseButton)';
}


}

/// @nodoc
abstract mixin class $DisplayImageRequestModelCopyWith<$Res>  {
  factory $DisplayImageRequestModelCopyWith(DisplayImageRequestModel value, $Res Function(DisplayImageRequestModel) _then) = _$DisplayImageRequestModelCopyWithImpl;
@useResult
$Res call({
 String image, bool showCloseButton
});




}
/// @nodoc
class _$DisplayImageRequestModelCopyWithImpl<$Res>
    implements $DisplayImageRequestModelCopyWith<$Res> {
  _$DisplayImageRequestModelCopyWithImpl(this._self, this._then);

  final DisplayImageRequestModel _self;
  final $Res Function(DisplayImageRequestModel) _then;

/// Create a copy of DisplayImageRequestModel
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? image = null,Object? showCloseButton = null,}) {
  return _then(_self.copyWith(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,showCloseButton: null == showCloseButton ? _self.showCloseButton : showCloseButton // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}

}


/// Adds pattern-matching-related methods to [DisplayImageRequestModel].
extension DisplayImageRequestModelPatterns on DisplayImageRequestModel {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _DisplayImageRequestModel value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _DisplayImageRequestModel() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _DisplayImageRequestModel value)  $default,){
final _that = this;
switch (_that) {
case _DisplayImageRequestModel():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _DisplayImageRequestModel value)?  $default,){
final _that = this;
switch (_that) {
case _DisplayImageRequestModel() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( String image,  bool showCloseButton)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _DisplayImageRequestModel() when $default != null:
return $default(_that.image,_that.showCloseButton);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( String image,  bool showCloseButton)  $default,) {final _that = this;
switch (_that) {
case _DisplayImageRequestModel():
return $default(_that.image,_that.showCloseButton);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( String image,  bool showCloseButton)?  $default,) {final _that = this;
switch (_that) {
case _DisplayImageRequestModel() when $default != null:
return $default(_that.image,_that.showCloseButton);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _DisplayImageRequestModel implements DisplayImageRequestModel {
  const _DisplayImageRequestModel({required this.image, this.showCloseButton = true});
  factory _DisplayImageRequestModel.fromJson(Map<String, dynamic> json) => _$DisplayImageRequestModelFromJson(json);

@override final  String image;
@override@JsonKey() final  bool showCloseButton;

/// Create a copy of DisplayImageRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$DisplayImageRequestModelCopyWith<_DisplayImageRequestModel> get copyWith => __$DisplayImageRequestModelCopyWithImpl<_DisplayImageRequestModel>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$DisplayImageRequestModelToJson(this, );
}

@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _DisplayImageRequestModel&&(identical(other.image, image) || other.image == image)&&(identical(other.showCloseButton, showCloseButton) || other.showCloseButton == showCloseButton));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode => Object.hash(runtimeType,image,showCloseButton);

@override
String toString() {
  return 'DisplayImageRequestModel(image: $image, showCloseButton: $showCloseButton)';
}


}

/// @nodoc
abstract mixin class _$DisplayImageRequestModelCopyWith<$Res> implements $DisplayImageRequestModelCopyWith<$Res> {
  factory _$DisplayImageRequestModelCopyWith(_DisplayImageRequestModel value, $Res Function(_DisplayImageRequestModel) _then) = __$DisplayImageRequestModelCopyWithImpl;
@override @useResult
$Res call({
 String image, bool showCloseButton
});




}
/// @nodoc
class __$DisplayImageRequestModelCopyWithImpl<$Res>
    implements _$DisplayImageRequestModelCopyWith<$Res> {
  __$DisplayImageRequestModelCopyWithImpl(this._self, this._then);

  final _DisplayImageRequestModel _self;
  final $Res Function(_DisplayImageRequestModel) _then;

/// Create a copy of DisplayImageRequestModel
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? image = null,Object? showCloseButton = null,}) {
  return _then(_DisplayImageRequestModel(
image: null == image ? _self.image : image // ignore: cast_nullable_to_non_nullable
as String,showCloseButton: null == showCloseButton ? _self.showCloseButton : showCloseButton // ignore: cast_nullable_to_non_nullable
as bool,
  ));
}


}

// dart format on
