// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint, type=warning, deprecated_member_use, deprecated_member_use_from_same_package
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'player_board.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format off
T _$identity<T>(T value) => value;

/// @nodoc
mixin _$PlayerBoard {

 List<Weapon> get weapons;
/// Create a copy of PlayerBoard
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$PlayerBoardCopyWith<PlayerBoard> get copyWith => _$PlayerBoardCopyWithImpl<PlayerBoard>(this as PlayerBoard, _$identity);

  /// Serializes this PlayerBoard to a JSON map.
  Map<String, dynamic> toJson();


@override
bool operator ==(Object other) {
  final _this = this as PlayerBoard;
  return identical(this, other) || (other.runtimeType == runtimeType&&other is PlayerBoard&&const DeepCollectionEquality().equals(other.weapons, _this.weapons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
  final _this = this as PlayerBoard;
  return Object.hash(runtimeType,const DeepCollectionEquality().hash(_this.weapons));
}

@override
String toString() {
  final _this = this as PlayerBoard;
  return 'PlayerBoard(weapons: ${_this.weapons})';
}


}

/// @nodoc
abstract mixin class $PlayerBoardCopyWith<$Res>  {
  factory $PlayerBoardCopyWith(PlayerBoard value, $Res Function(PlayerBoard) _then) = _$PlayerBoardCopyWithImpl;
@useResult
$Res call({
 List<Weapon> weapons
});




}
/// @nodoc
class _$PlayerBoardCopyWithImpl<$Res>
    implements $PlayerBoardCopyWith<$Res> {
  _$PlayerBoardCopyWithImpl(this._self, this._then);

  final PlayerBoard _self;
  final $Res Function(PlayerBoard) _then;

/// Create a copy of PlayerBoard
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? weapons = null,}) {
  return _then(PlayerBoard(
weapons: null == weapons ? _self.weapons : weapons // ignore: cast_nullable_to_non_nullable
as List<Weapon>,
  ));
}

}


/// Adds pattern-matching-related methods to [PlayerBoard].
extension PlayerBoardPatterns on PlayerBoard {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _PlayerBoard value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _PlayerBoard() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _PlayerBoard value)  $default,){
final _that = this;
switch (_that) {
case _PlayerBoard():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _PlayerBoard value)?  $default,){
final _that = this;
switch (_that) {
case _PlayerBoard() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( List<Weapon> weapons)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _PlayerBoard() when $default != null:
return $default(_that.weapons);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( List<Weapon> weapons)  $default,) {final _that = this;
switch (_that) {
case _PlayerBoard():
return $default(_that.weapons);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( List<Weapon> weapons)?  $default,) {final _that = this;
switch (_that) {
case _PlayerBoard() when $default != null:
return $default(_that.weapons);case _:
  return null;

}
}

}

/// @nodoc
@JsonSerializable()

class _PlayerBoard implements PlayerBoard {
  const _PlayerBoard({ List<Weapon> weapons = const []}): _weapons = weapons;
  factory _PlayerBoard.fromJson(Map<String, dynamic> json) => _$PlayerBoardFromJson(json);

 final  List<Weapon> _weapons;
@override@JsonKey() List<Weapon> get weapons {
  if (_weapons is EqualUnmodifiableListView) return _weapons;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_weapons);
}


/// Create a copy of PlayerBoard
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$PlayerBoardCopyWith<_PlayerBoard> get copyWith => __$PlayerBoardCopyWithImpl<_PlayerBoard>(this, _$identity);

@override
Map<String, dynamic> toJson() {
  return _$PlayerBoardToJson(this, );
}

@override
bool operator ==(Object other) {
    return identical(this, other) || (other.runtimeType == runtimeType&&other is _PlayerBoard&&const DeepCollectionEquality().equals(other.weapons, _weapons));
}

@JsonKey(includeFromJson: false, includeToJson: false)
@override
int get hashCode {
    return Object.hash(runtimeType,const DeepCollectionEquality().hash(_weapons));
}

@override
String toString() {
    return 'PlayerBoard(weapons: $weapons)';
}


}

/// @nodoc
abstract mixin class _$PlayerBoardCopyWith<$Res> implements $PlayerBoardCopyWith<$Res> {
  factory _$PlayerBoardCopyWith(_PlayerBoard value, $Res Function(_PlayerBoard) _then) = __$PlayerBoardCopyWithImpl;
@override @useResult
$Res call({
 List<Weapon> weapons
});




}
/// @nodoc
class __$PlayerBoardCopyWithImpl<$Res>
    implements _$PlayerBoardCopyWith<$Res> {
  __$PlayerBoardCopyWithImpl(this._self, this._then);

  final _PlayerBoard _self;
  final $Res Function(_PlayerBoard) _then;

/// Create a copy of PlayerBoard
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? weapons = null,}) {
  return _then(_PlayerBoard(
weapons: null == weapons ? _self._weapons : weapons // ignore: cast_nullable_to_non_nullable
as List<Weapon>,
  ));
}


}

// dart format on
