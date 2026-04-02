// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'product_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProductState {

 FetchProductsState get fetchProductsState; List<ProductEntity> get allProducts;
/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProductStateCopyWith<ProductState> get copyWith => _$ProductStateCopyWithImpl<ProductState>(this as ProductState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProductState&&(identical(other.fetchProductsState, fetchProductsState) || other.fetchProductsState == fetchProductsState)&&const DeepCollectionEquality().equals(other.allProducts, allProducts));
}


@override
int get hashCode => Object.hash(runtimeType,fetchProductsState,const DeepCollectionEquality().hash(allProducts));

@override
String toString() {
  return 'ProductState(fetchProductsState: $fetchProductsState, allProducts: $allProducts)';
}


}

/// @nodoc
abstract mixin class $ProductStateCopyWith<$Res>  {
  factory $ProductStateCopyWith(ProductState value, $Res Function(ProductState) _then) = _$ProductStateCopyWithImpl;
@useResult
$Res call({
 FetchProductsState fetchProductsState, List<ProductEntity> allProducts
});


$FetchProductsStateCopyWith<$Res> get fetchProductsState;

}
/// @nodoc
class _$ProductStateCopyWithImpl<$Res>
    implements $ProductStateCopyWith<$Res> {
  _$ProductStateCopyWithImpl(this._self, this._then);

  final ProductState _self;
  final $Res Function(ProductState) _then;

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fetchProductsState = null,Object? allProducts = null,}) {
  return _then(_self.copyWith(
fetchProductsState: null == fetchProductsState ? _self.fetchProductsState : fetchProductsState // ignore: cast_nullable_to_non_nullable
as FetchProductsState,allProducts: null == allProducts ? _self.allProducts : allProducts // ignore: cast_nullable_to_non_nullable
as List<ProductEntity>,
  ));
}
/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FetchProductsStateCopyWith<$Res> get fetchProductsState {
  
  return $FetchProductsStateCopyWith<$Res>(_self.fetchProductsState, (value) {
    return _then(_self.copyWith(fetchProductsState: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProductState].
extension ProductStatePatterns on ProductState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProductState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProductState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProductState value)  $default,){
final _that = this;
switch (_that) {
case _ProductState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProductState value)?  $default,){
final _that = this;
switch (_that) {
case _ProductState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FetchProductsState fetchProductsState,  List<ProductEntity> allProducts)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProductState() when $default != null:
return $default(_that.fetchProductsState,_that.allProducts);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FetchProductsState fetchProductsState,  List<ProductEntity> allProducts)  $default,) {final _that = this;
switch (_that) {
case _ProductState():
return $default(_that.fetchProductsState,_that.allProducts);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FetchProductsState fetchProductsState,  List<ProductEntity> allProducts)?  $default,) {final _that = this;
switch (_that) {
case _ProductState() when $default != null:
return $default(_that.fetchProductsState,_that.allProducts);case _:
  return null;

}
}

}

/// @nodoc


class _ProductState implements ProductState {
   _ProductState({this.fetchProductsState = const FetchProductsState.initial(), final  List<ProductEntity> allProducts = const []}): _allProducts = allProducts;
  

@override@JsonKey() final  FetchProductsState fetchProductsState;
 final  List<ProductEntity> _allProducts;
@override@JsonKey() List<ProductEntity> get allProducts {
  if (_allProducts is EqualUnmodifiableListView) return _allProducts;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_allProducts);
}


/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProductStateCopyWith<_ProductState> get copyWith => __$ProductStateCopyWithImpl<_ProductState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProductState&&(identical(other.fetchProductsState, fetchProductsState) || other.fetchProductsState == fetchProductsState)&&const DeepCollectionEquality().equals(other._allProducts, _allProducts));
}


@override
int get hashCode => Object.hash(runtimeType,fetchProductsState,const DeepCollectionEquality().hash(_allProducts));

@override
String toString() {
  return 'ProductState(fetchProductsState: $fetchProductsState, allProducts: $allProducts)';
}


}

/// @nodoc
abstract mixin class _$ProductStateCopyWith<$Res> implements $ProductStateCopyWith<$Res> {
  factory _$ProductStateCopyWith(_ProductState value, $Res Function(_ProductState) _then) = __$ProductStateCopyWithImpl;
@override @useResult
$Res call({
 FetchProductsState fetchProductsState, List<ProductEntity> allProducts
});


@override $FetchProductsStateCopyWith<$Res> get fetchProductsState;

}
/// @nodoc
class __$ProductStateCopyWithImpl<$Res>
    implements _$ProductStateCopyWith<$Res> {
  __$ProductStateCopyWithImpl(this._self, this._then);

  final _ProductState _self;
  final $Res Function(_ProductState) _then;

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fetchProductsState = null,Object? allProducts = null,}) {
  return _then(_ProductState(
fetchProductsState: null == fetchProductsState ? _self.fetchProductsState : fetchProductsState // ignore: cast_nullable_to_non_nullable
as FetchProductsState,allProducts: null == allProducts ? _self._allProducts : allProducts // ignore: cast_nullable_to_non_nullable
as List<ProductEntity>,
  ));
}

/// Create a copy of ProductState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FetchProductsStateCopyWith<$Res> get fetchProductsState {
  
  return $FetchProductsStateCopyWith<$Res>(_self.fetchProductsState, (value) {
    return _then(_self.copyWith(fetchProductsState: value));
  });
}
}

/// @nodoc
mixin _$FetchProductsState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchProductsState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchProductsState()';
}


}

/// @nodoc
class $FetchProductsStateCopyWith<$Res>  {
$FetchProductsStateCopyWith(FetchProductsState _, $Res Function(FetchProductsState) __);
}


/// Adds pattern-matching-related methods to [FetchProductsState].
extension FetchProductsStatePatterns on FetchProductsState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchProductsStateInitial value)?  initial,TResult Function( _FetchProductsStateLoading value)?  loading,TResult Function( _FetchProductsStateSuccess value)?  success,TResult Function( _FetchProductsStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchProductsStateInitial() when initial != null:
return initial(_that);case _FetchProductsStateLoading() when loading != null:
return loading(_that);case _FetchProductsStateSuccess() when success != null:
return success(_that);case _FetchProductsStateError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchProductsStateInitial value)  initial,required TResult Function( _FetchProductsStateLoading value)  loading,required TResult Function( _FetchProductsStateSuccess value)  success,required TResult Function( _FetchProductsStateError value)  error,}){
final _that = this;
switch (_that) {
case _FetchProductsStateInitial():
return initial(_that);case _FetchProductsStateLoading():
return loading(_that);case _FetchProductsStateSuccess():
return success(_that);case _FetchProductsStateError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchProductsStateInitial value)?  initial,TResult? Function( _FetchProductsStateLoading value)?  loading,TResult? Function( _FetchProductsStateSuccess value)?  success,TResult? Function( _FetchProductsStateError value)?  error,}){
final _that = this;
switch (_that) {
case _FetchProductsStateInitial() when initial != null:
return initial(_that);case _FetchProductsStateLoading() when loading != null:
return loading(_that);case _FetchProductsStateSuccess() when success != null:
return success(_that);case _FetchProductsStateError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( List<ProductEntity> products)?  success,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchProductsStateInitial() when initial != null:
return initial();case _FetchProductsStateLoading() when loading != null:
return loading();case _FetchProductsStateSuccess() when success != null:
return success(_that.products);case _FetchProductsStateError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( List<ProductEntity> products)  success,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case _FetchProductsStateInitial():
return initial();case _FetchProductsStateLoading():
return loading();case _FetchProductsStateSuccess():
return success(_that.products);case _FetchProductsStateError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( List<ProductEntity> products)?  success,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case _FetchProductsStateInitial() when initial != null:
return initial();case _FetchProductsStateLoading() when loading != null:
return loading();case _FetchProductsStateSuccess() when success != null:
return success(_that.products);case _FetchProductsStateError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _FetchProductsStateInitial implements FetchProductsState {
  const _FetchProductsStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchProductsStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchProductsState.initial()';
}


}




/// @nodoc


class _FetchProductsStateLoading implements FetchProductsState {
  const _FetchProductsStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchProductsStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchProductsState.loading()';
}


}




/// @nodoc


class _FetchProductsStateSuccess implements FetchProductsState {
  const _FetchProductsStateSuccess(final  List<ProductEntity> products): _products = products;
  

 final  List<ProductEntity> _products;
 List<ProductEntity> get products {
  if (_products is EqualUnmodifiableListView) return _products;
  // ignore: implicit_dynamic_type
  return EqualUnmodifiableListView(_products);
}


/// Create a copy of FetchProductsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchProductsStateSuccessCopyWith<_FetchProductsStateSuccess> get copyWith => __$FetchProductsStateSuccessCopyWithImpl<_FetchProductsStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchProductsStateSuccess&&const DeepCollectionEquality().equals(other._products, _products));
}


@override
int get hashCode => Object.hash(runtimeType,const DeepCollectionEquality().hash(_products));

@override
String toString() {
  return 'FetchProductsState.success(products: $products)';
}


}

/// @nodoc
abstract mixin class _$FetchProductsStateSuccessCopyWith<$Res> implements $FetchProductsStateCopyWith<$Res> {
  factory _$FetchProductsStateSuccessCopyWith(_FetchProductsStateSuccess value, $Res Function(_FetchProductsStateSuccess) _then) = __$FetchProductsStateSuccessCopyWithImpl;
@useResult
$Res call({
 List<ProductEntity> products
});




}
/// @nodoc
class __$FetchProductsStateSuccessCopyWithImpl<$Res>
    implements _$FetchProductsStateSuccessCopyWith<$Res> {
  __$FetchProductsStateSuccessCopyWithImpl(this._self, this._then);

  final _FetchProductsStateSuccess _self;
  final $Res Function(_FetchProductsStateSuccess) _then;

/// Create a copy of FetchProductsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? products = null,}) {
  return _then(_FetchProductsStateSuccess(
null == products ? _self._products : products // ignore: cast_nullable_to_non_nullable
as List<ProductEntity>,
  ));
}


}

/// @nodoc


class _FetchProductsStateError implements FetchProductsState {
  const _FetchProductsStateError(this.failure);
  

 final  Failure failure;

/// Create a copy of FetchProductsState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchProductsStateErrorCopyWith<_FetchProductsStateError> get copyWith => __$FetchProductsStateErrorCopyWithImpl<_FetchProductsStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchProductsStateError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'FetchProductsState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$FetchProductsStateErrorCopyWith<$Res> implements $FetchProductsStateCopyWith<$Res> {
  factory _$FetchProductsStateErrorCopyWith(_FetchProductsStateError value, $Res Function(_FetchProductsStateError) _then) = __$FetchProductsStateErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$FetchProductsStateErrorCopyWithImpl<$Res>
    implements _$FetchProductsStateErrorCopyWith<$Res> {
  __$FetchProductsStateErrorCopyWithImpl(this._self, this._then);

  final _FetchProductsStateError _self;
  final $Res Function(_FetchProductsStateError) _then;

/// Create a copy of FetchProductsState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_FetchProductsStateError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
