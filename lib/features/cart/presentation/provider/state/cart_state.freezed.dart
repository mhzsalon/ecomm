// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'cart_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$CartState {

 FetchCartListState get fetchCartState; AddToCartState get addToCartState;
/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$CartStateCopyWith<CartState> get copyWith => _$CartStateCopyWithImpl<CartState>(this as CartState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is CartState&&(identical(other.fetchCartState, fetchCartState) || other.fetchCartState == fetchCartState)&&(identical(other.addToCartState, addToCartState) || other.addToCartState == addToCartState));
}


@override
int get hashCode => Object.hash(runtimeType,fetchCartState,addToCartState);

@override
String toString() {
  return 'CartState(fetchCartState: $fetchCartState, addToCartState: $addToCartState)';
}


}

/// @nodoc
abstract mixin class $CartStateCopyWith<$Res>  {
  factory $CartStateCopyWith(CartState value, $Res Function(CartState) _then) = _$CartStateCopyWithImpl;
@useResult
$Res call({
 FetchCartListState fetchCartState, AddToCartState addToCartState
});


$FetchCartListStateCopyWith<$Res> get fetchCartState;$AddToCartStateCopyWith<$Res> get addToCartState;

}
/// @nodoc
class _$CartStateCopyWithImpl<$Res>
    implements $CartStateCopyWith<$Res> {
  _$CartStateCopyWithImpl(this._self, this._then);

  final CartState _self;
  final $Res Function(CartState) _then;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fetchCartState = null,Object? addToCartState = null,}) {
  return _then(_self.copyWith(
fetchCartState: null == fetchCartState ? _self.fetchCartState : fetchCartState // ignore: cast_nullable_to_non_nullable
as FetchCartListState,addToCartState: null == addToCartState ? _self.addToCartState : addToCartState // ignore: cast_nullable_to_non_nullable
as AddToCartState,
  ));
}
/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FetchCartListStateCopyWith<$Res> get fetchCartState {
  
  return $FetchCartListStateCopyWith<$Res>(_self.fetchCartState, (value) {
    return _then(_self.copyWith(fetchCartState: value));
  });
}/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddToCartStateCopyWith<$Res> get addToCartState {
  
  return $AddToCartStateCopyWith<$Res>(_self.addToCartState, (value) {
    return _then(_self.copyWith(addToCartState: value));
  });
}
}


/// Adds pattern-matching-related methods to [CartState].
extension CartStatePatterns on CartState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _CartState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _CartState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _CartState value)  $default,){
final _that = this;
switch (_that) {
case _CartState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _CartState value)?  $default,){
final _that = this;
switch (_that) {
case _CartState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FetchCartListState fetchCartState,  AddToCartState addToCartState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _CartState() when $default != null:
return $default(_that.fetchCartState,_that.addToCartState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FetchCartListState fetchCartState,  AddToCartState addToCartState)  $default,) {final _that = this;
switch (_that) {
case _CartState():
return $default(_that.fetchCartState,_that.addToCartState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FetchCartListState fetchCartState,  AddToCartState addToCartState)?  $default,) {final _that = this;
switch (_that) {
case _CartState() when $default != null:
return $default(_that.fetchCartState,_that.addToCartState);case _:
  return null;

}
}

}

/// @nodoc


class _CartState implements CartState {
   _CartState({this.fetchCartState = const FetchCartListState.initial(), this.addToCartState = const AddToCartState.initial()});
  

@override@JsonKey() final  FetchCartListState fetchCartState;
@override@JsonKey() final  AddToCartState addToCartState;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$CartStateCopyWith<_CartState> get copyWith => __$CartStateCopyWithImpl<_CartState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _CartState&&(identical(other.fetchCartState, fetchCartState) || other.fetchCartState == fetchCartState)&&(identical(other.addToCartState, addToCartState) || other.addToCartState == addToCartState));
}


@override
int get hashCode => Object.hash(runtimeType,fetchCartState,addToCartState);

@override
String toString() {
  return 'CartState(fetchCartState: $fetchCartState, addToCartState: $addToCartState)';
}


}

/// @nodoc
abstract mixin class _$CartStateCopyWith<$Res> implements $CartStateCopyWith<$Res> {
  factory _$CartStateCopyWith(_CartState value, $Res Function(_CartState) _then) = __$CartStateCopyWithImpl;
@override @useResult
$Res call({
 FetchCartListState fetchCartState, AddToCartState addToCartState
});


@override $FetchCartListStateCopyWith<$Res> get fetchCartState;@override $AddToCartStateCopyWith<$Res> get addToCartState;

}
/// @nodoc
class __$CartStateCopyWithImpl<$Res>
    implements _$CartStateCopyWith<$Res> {
  __$CartStateCopyWithImpl(this._self, this._then);

  final _CartState _self;
  final $Res Function(_CartState) _then;

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fetchCartState = null,Object? addToCartState = null,}) {
  return _then(_CartState(
fetchCartState: null == fetchCartState ? _self.fetchCartState : fetchCartState // ignore: cast_nullable_to_non_nullable
as FetchCartListState,addToCartState: null == addToCartState ? _self.addToCartState : addToCartState // ignore: cast_nullable_to_non_nullable
as AddToCartState,
  ));
}

/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FetchCartListStateCopyWith<$Res> get fetchCartState {
  
  return $FetchCartListStateCopyWith<$Res>(_self.fetchCartState, (value) {
    return _then(_self.copyWith(fetchCartState: value));
  });
}/// Create a copy of CartState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$AddToCartStateCopyWith<$Res> get addToCartState {
  
  return $AddToCartStateCopyWith<$Res>(_self.addToCartState, (value) {
    return _then(_self.copyWith(addToCartState: value));
  });
}
}

/// @nodoc
mixin _$FetchCartListState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchCartListState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchCartListState()';
}


}

/// @nodoc
class $FetchCartListStateCopyWith<$Res>  {
$FetchCartListStateCopyWith(FetchCartListState _, $Res Function(FetchCartListState) __);
}


/// Adds pattern-matching-related methods to [FetchCartListState].
extension FetchCartListStatePatterns on FetchCartListState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchCartListStateInitial value)?  initial,TResult Function( _FetchCartListStateLoading value)?  loading,TResult Function( _FetchCartListStateSuccess value)?  success,TResult Function( _FetchCartListStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchCartListStateInitial() when initial != null:
return initial(_that);case _FetchCartListStateLoading() when loading != null:
return loading(_that);case _FetchCartListStateSuccess() when success != null:
return success(_that);case _FetchCartListStateError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchCartListStateInitial value)  initial,required TResult Function( _FetchCartListStateLoading value)  loading,required TResult Function( _FetchCartListStateSuccess value)  success,required TResult Function( _FetchCartListStateError value)  error,}){
final _that = this;
switch (_that) {
case _FetchCartListStateInitial():
return initial(_that);case _FetchCartListStateLoading():
return loading(_that);case _FetchCartListStateSuccess():
return success(_that);case _FetchCartListStateError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchCartListStateInitial value)?  initial,TResult? Function( _FetchCartListStateLoading value)?  loading,TResult? Function( _FetchCartListStateSuccess value)?  success,TResult? Function( _FetchCartListStateError value)?  error,}){
final _that = this;
switch (_that) {
case _FetchCartListStateInitial() when initial != null:
return initial(_that);case _FetchCartListStateLoading() when loading != null:
return loading(_that);case _FetchCartListStateSuccess() when success != null:
return success(_that);case _FetchCartListStateError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<CartEntity> items)?  success,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchCartListStateInitial() when initial != null:
return initial();case _FetchCartListStateLoading() when loading != null:
return loading();case _FetchCartListStateSuccess() when success != null:
return success(_that.items);case _FetchCartListStateError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<CartEntity> items)  success,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case _FetchCartListStateInitial():
return initial();case _FetchCartListStateLoading():
return loading();case _FetchCartListStateSuccess():
return success(_that.items);case _FetchCartListStateError():
return error(_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<CartEntity> items)?  success,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case _FetchCartListStateInitial() when initial != null:
return initial();case _FetchCartListStateLoading() when loading != null:
return loading();case _FetchCartListStateSuccess() when success != null:
return success(_that.items);case _FetchCartListStateError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _FetchCartListStateInitial implements FetchCartListState {
  const _FetchCartListStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchCartListStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchCartListState.initial()';
}


}




/// @nodoc


class _FetchCartListStateLoading implements FetchCartListState {
  const _FetchCartListStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchCartListStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchCartListState.loading()';
}


}




/// @nodoc


class _FetchCartListStateSuccess implements FetchCartListState {
  const _FetchCartListStateSuccess(final  List<CartEntity> items): _items = items;
  

 final  List<CartEntity> _items;
 List<CartEntity> get items {
  if (_items is EqualUnmodifiableListView) return _items;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_items);
}


/// Create a copy of FetchCartListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchCartListStateSuccessCopyWith<_FetchCartListStateSuccess> get copyWith => __$FetchCartListStateSuccessCopyWithImpl<_FetchCartListStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchCartListStateSuccess&&const DeepCollectionEquality().equals(other._items, _items));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_items));

@override
String toString() {
  return 'FetchCartListState.success(items: $items)';
}


}

/// @nodoc
abstract mixin class _$FetchCartListStateSuccessCopyWith<$Res> implements $FetchCartListStateCopyWith<$Res> {
  factory _$FetchCartListStateSuccessCopyWith(_FetchCartListStateSuccess value, $Res Function(_FetchCartListStateSuccess) _then) = __$FetchCartListStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<CartEntity> items
});




}
/// @nodoc
class __$FetchCartListStateSuccessCopyWithImpl<$Res>
    implements _$FetchCartListStateSuccessCopyWith<$Res> {
  __$FetchCartListStateSuccessCopyWithImpl(this._self, this._then);

  final _FetchCartListStateSuccess _self;
  final $Res Function(_FetchCartListStateSuccess) _then;

/// Create a copy of FetchCartListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? items = null,}) {
  return _then(_FetchCartListStateSuccess(
null == items ? _self._items : items // ignore: cast_nullable_to_non_nullable
as List<CartEntity>,
  ));
}


}

/// @nodoc


class _FetchCartListStateError implements FetchCartListState {
  const _FetchCartListStateError(this.failure);
  

 final  Failure failure;

/// Create a copy of FetchCartListState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchCartListStateErrorCopyWith<_FetchCartListStateError> get copyWith => __$FetchCartListStateErrorCopyWithImpl<_FetchCartListStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchCartListStateError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'FetchCartListState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$FetchCartListStateErrorCopyWith<$Res> implements $FetchCartListStateCopyWith<$Res> {
  factory _$FetchCartListStateErrorCopyWith(_FetchCartListStateError value, $Res Function(_FetchCartListStateError) _then) = __$FetchCartListStateErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$FetchCartListStateErrorCopyWithImpl<$Res>
    implements _$FetchCartListStateErrorCopyWith<$Res> {
  __$FetchCartListStateErrorCopyWithImpl(this._self, this._then);

  final _FetchCartListStateError _self;
  final $Res Function(_FetchCartListStateError) _then;

/// Create a copy of FetchCartListState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_FetchCartListStateError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

/// @nodoc
mixin _$AddToCartState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AddToCartState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddToCartState()';
}


}

/// @nodoc
class $AddToCartStateCopyWith<$Res>  {
$AddToCartStateCopyWith(AddToCartState _, $Res Function(AddToCartState) __);
}


/// Adds pattern-matching-related methods to [AddToCartState].
extension AddToCartStatePatterns on AddToCartState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _AddToCartStateInitial value)?  initial,TResult Function( _AddToCartStateLoading value)?  loading,TResult Function( _AddToCartStateSuccess value)?  success,TResult Function( _AddToCartStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AddToCartStateInitial() when initial != null:
return initial(_that);case _AddToCartStateLoading() when loading != null:
return loading(_that);case _AddToCartStateSuccess() when success != null:
return success(_that);case _AddToCartStateError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _AddToCartStateInitial value)  initial,required TResult Function( _AddToCartStateLoading value)  loading,required TResult Function( _AddToCartStateSuccess value)  success,required TResult Function( _AddToCartStateError value)  error,}){
final _that = this;
switch (_that) {
case _AddToCartStateInitial():
return initial(_that);case _AddToCartStateLoading():
return loading(_that);case _AddToCartStateSuccess():
return success(_that);case _AddToCartStateError():
return error(_that);case _:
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _AddToCartStateInitial value)?  initial,TResult? Function( _AddToCartStateLoading value)?  loading,TResult? Function( _AddToCartStateSuccess value)?  success,TResult? Function( _AddToCartStateError value)?  error,}){
final _that = this;
switch (_that) {
case _AddToCartStateInitial() when initial != null:
return initial(_that);case _AddToCartStateLoading() when loading != null:
return loading(_that);case _AddToCartStateSuccess() when success != null:
return success(_that);case _AddToCartStateError() when error != null:
return error(_that);case _:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function()?  success,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AddToCartStateInitial() when initial != null:
return initial();case _AddToCartStateLoading() when loading != null:
return loading();case _AddToCartStateSuccess() when success != null:
return success();case _AddToCartStateError() when error != null:
return error(_that.failure);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function()  success,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case _AddToCartStateInitial():
return initial();case _AddToCartStateLoading():
return loading();case _AddToCartStateSuccess():
return success();case _AddToCartStateError():
return error(_that.failure);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function()?  success,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case _AddToCartStateInitial() when initial != null:
return initial();case _AddToCartStateLoading() when loading != null:
return loading();case _AddToCartStateSuccess() when success != null:
return success();case _AddToCartStateError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _AddToCartStateInitial implements AddToCartState {
  const _AddToCartStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddToCartStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddToCartState.initial()';
}


}




/// @nodoc


class _AddToCartStateLoading implements AddToCartState {
  const _AddToCartStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddToCartStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddToCartState.loading()';
}


}




/// @nodoc


class _AddToCartStateSuccess implements AddToCartState {
  const _AddToCartStateSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddToCartStateSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'AddToCartState.success()';
}


}




/// @nodoc


class _AddToCartStateError implements AddToCartState {
  const _AddToCartStateError(this.failure);
  

 final  Failure failure;

/// Create a copy of AddToCartState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AddToCartStateErrorCopyWith<_AddToCartStateError> get copyWith => __$AddToCartStateErrorCopyWithImpl<_AddToCartStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AddToCartStateError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'AddToCartState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$AddToCartStateErrorCopyWith<$Res> implements $AddToCartStateCopyWith<$Res> {
  factory _$AddToCartStateErrorCopyWith(_AddToCartStateError value, $Res Function(_AddToCartStateError) _then) = __$AddToCartStateErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$AddToCartStateErrorCopyWithImpl<$Res>
    implements _$AddToCartStateErrorCopyWith<$Res> {
  __$AddToCartStateErrorCopyWithImpl(this._self, this._then);

  final _AddToCartStateError _self;
  final $Res Function(_AddToCartStateError) _then;

/// Create a copy of AddToCartState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_AddToCartStateError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
