// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'auth_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$AuthState {

 LoginState get loginState; RegisterState get registerState; String? get cachedUserId;
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$AuthStateCopyWith<AuthState> get copyWith => _$AuthStateCopyWithImpl<AuthState>(this as AuthState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is AuthState&&(identical(other.loginState, loginState) || other.loginState == loginState)&&(identical(other.registerState, registerState) || other.registerState == registerState)&&(identical(other.cachedUserId, cachedUserId) || other.cachedUserId == cachedUserId));
}


@override
int get hashCode => Object.hash(runtimeType,loginState,registerState,cachedUserId);

@override
String toString() {
  return 'AuthState(loginState: $loginState, registerState: $registerState, cachedUserId: $cachedUserId)';
}


}

/// @nodoc
abstract mixin class $AuthStateCopyWith<$Res>  {
  factory $AuthStateCopyWith(AuthState value, $Res Function(AuthState) _then) = _$AuthStateCopyWithImpl;
@useResult
$Res call({
 LoginState loginState, RegisterState registerState, String? cachedUserId
});


$LoginStateCopyWith<$Res> get loginState;$RegisterStateCopyWith<$Res> get registerState;

}
/// @nodoc
class _$AuthStateCopyWithImpl<$Res>
    implements $AuthStateCopyWith<$Res> {
  _$AuthStateCopyWithImpl(this._self, this._then);

  final AuthState _self;
  final $Res Function(AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? loginState = null,Object? registerState = null,Object? cachedUserId = freezed,}) {
  return _then(_self.copyWith(
loginState: null == loginState ? _self.loginState : loginState // ignore: cast_nullable_to_non_nullable
as LoginState,registerState: null == registerState ? _self.registerState : registerState // ignore: cast_nullable_to_non_nullable
as RegisterState,cachedUserId: freezed == cachedUserId ? _self.cachedUserId : cachedUserId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}
/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginStateCopyWith<$Res> get loginState {
  
  return $LoginStateCopyWith<$Res>(_self.loginState, (value) {
    return _then(_self.copyWith(loginState: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegisterStateCopyWith<$Res> get registerState {
  
  return $RegisterStateCopyWith<$Res>(_self.registerState, (value) {
    return _then(_self.copyWith(registerState: value));
  });
}
}


/// Adds pattern-matching-related methods to [AuthState].
extension AuthStatePatterns on AuthState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _AuthState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _AuthState value)  $default,){
final _that = this;
switch (_that) {
case _AuthState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _AuthState value)?  $default,){
final _that = this;
switch (_that) {
case _AuthState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( LoginState loginState,  RegisterState registerState,  String? cachedUserId)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.loginState,_that.registerState,_that.cachedUserId);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( LoginState loginState,  RegisterState registerState,  String? cachedUserId)  $default,) {final _that = this;
switch (_that) {
case _AuthState():
return $default(_that.loginState,_that.registerState,_that.cachedUserId);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( LoginState loginState,  RegisterState registerState,  String? cachedUserId)?  $default,) {final _that = this;
switch (_that) {
case _AuthState() when $default != null:
return $default(_that.loginState,_that.registerState,_that.cachedUserId);case _:
  return null;

}
}

}

/// @nodoc


class _AuthState implements AuthState {
   _AuthState({this.loginState = const LoginState.initial(), this.registerState = const RegisterState.initial(), this.cachedUserId});
  

@override@JsonKey() final  LoginState loginState;
@override@JsonKey() final  RegisterState registerState;
@override final  String? cachedUserId;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$AuthStateCopyWith<_AuthState> get copyWith => __$AuthStateCopyWithImpl<_AuthState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _AuthState&&(identical(other.loginState, loginState) || other.loginState == loginState)&&(identical(other.registerState, registerState) || other.registerState == registerState)&&(identical(other.cachedUserId, cachedUserId) || other.cachedUserId == cachedUserId));
}


@override
int get hashCode => Object.hash(runtimeType,loginState,registerState,cachedUserId);

@override
String toString() {
  return 'AuthState(loginState: $loginState, registerState: $registerState, cachedUserId: $cachedUserId)';
}


}

/// @nodoc
abstract mixin class _$AuthStateCopyWith<$Res> implements $AuthStateCopyWith<$Res> {
  factory _$AuthStateCopyWith(_AuthState value, $Res Function(_AuthState) _then) = __$AuthStateCopyWithImpl;
@override @useResult
$Res call({
 LoginState loginState, RegisterState registerState, String? cachedUserId
});


@override $LoginStateCopyWith<$Res> get loginState;@override $RegisterStateCopyWith<$Res> get registerState;

}
/// @nodoc
class __$AuthStateCopyWithImpl<$Res>
    implements _$AuthStateCopyWith<$Res> {
  __$AuthStateCopyWithImpl(this._self, this._then);

  final _AuthState _self;
  final $Res Function(_AuthState) _then;

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? loginState = null,Object? registerState = null,Object? cachedUserId = freezed,}) {
  return _then(_AuthState(
loginState: null == loginState ? _self.loginState : loginState // ignore: cast_nullable_to_non_nullable
as LoginState,registerState: null == registerState ? _self.registerState : registerState // ignore: cast_nullable_to_non_nullable
as RegisterState,cachedUserId: freezed == cachedUserId ? _self.cachedUserId : cachedUserId // ignore: cast_nullable_to_non_nullable
as String?,
  ));
}

/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$LoginStateCopyWith<$Res> get loginState {
  
  return $LoginStateCopyWith<$Res>(_self.loginState, (value) {
    return _then(_self.copyWith(loginState: value));
  });
}/// Create a copy of AuthState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$RegisterStateCopyWith<$Res> get registerState {
  
  return $RegisterStateCopyWith<$Res>(_self.registerState, (value) {
    return _then(_self.copyWith(registerState: value));
  });
}
}

/// @nodoc
mixin _$LoginState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is LoginState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState()';
}


}

/// @nodoc
class $LoginStateCopyWith<$Res>  {
$LoginStateCopyWith(LoginState _, $Res Function(LoginState) __);
}


/// Adds pattern-matching-related methods to [LoginState].
extension LoginStatePatterns on LoginState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _LoginStateInitial value)?  initial,TResult Function( _LoginStateLoading value)?  loading,TResult Function( _LoginStateSuccess value)?  success,TResult Function( _LoginStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _LoginStateInitial() when initial != null:
return initial(_that);case _LoginStateLoading() when loading != null:
return loading(_that);case _LoginStateSuccess() when success != null:
return success(_that);case _LoginStateError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _LoginStateInitial value)  initial,required TResult Function( _LoginStateLoading value)  loading,required TResult Function( _LoginStateSuccess value)  success,required TResult Function( _LoginStateError value)  error,}){
final _that = this;
switch (_that) {
case _LoginStateInitial():
return initial(_that);case _LoginStateLoading():
return loading(_that);case _LoginStateSuccess():
return success(_that);case _LoginStateError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _LoginStateInitial value)?  initial,TResult? Function( _LoginStateLoading value)?  loading,TResult? Function( _LoginStateSuccess value)?  success,TResult? Function( _LoginStateError value)?  error,}){
final _that = this;
switch (_that) {
case _LoginStateInitial() when initial != null:
return initial(_that);case _LoginStateLoading() when loading != null:
return loading(_that);case _LoginStateSuccess() when success != null:
return success(_that);case _LoginStateError() when error != null:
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
case _LoginStateInitial() when initial != null:
return initial();case _LoginStateLoading() when loading != null:
return loading();case _LoginStateSuccess() when success != null:
return success();case _LoginStateError() when error != null:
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
case _LoginStateInitial():
return initial();case _LoginStateLoading():
return loading();case _LoginStateSuccess():
return success();case _LoginStateError():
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
case _LoginStateInitial() when initial != null:
return initial();case _LoginStateLoading() when loading != null:
return loading();case _LoginStateSuccess() when success != null:
return success();case _LoginStateError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _LoginStateInitial implements LoginState {
  const _LoginStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.initial()';
}


}




/// @nodoc


class _LoginStateLoading implements LoginState {
  const _LoginStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.loading()';
}


}




/// @nodoc


class _LoginStateSuccess implements LoginState {
  const _LoginStateSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginStateSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'LoginState.success()';
}


}




/// @nodoc


class _LoginStateError implements LoginState {
  const _LoginStateError(this.failure);
  

 final  Failure failure;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$LoginStateErrorCopyWith<_LoginStateError> get copyWith => __$LoginStateErrorCopyWithImpl<_LoginStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _LoginStateError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'LoginState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$LoginStateErrorCopyWith<$Res> implements $LoginStateCopyWith<$Res> {
  factory _$LoginStateErrorCopyWith(_LoginStateError value, $Res Function(_LoginStateError) _then) = __$LoginStateErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$LoginStateErrorCopyWithImpl<$Res>
    implements _$LoginStateErrorCopyWith<$Res> {
  __$LoginStateErrorCopyWithImpl(this._self, this._then);

  final _LoginStateError _self;
  final $Res Function(_LoginStateError) _then;

/// Create a copy of LoginState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_LoginStateError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

/// @nodoc
mixin _$RegisterState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is RegisterState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterState()';
}


}

/// @nodoc
class $RegisterStateCopyWith<$Res>  {
$RegisterStateCopyWith(RegisterState _, $Res Function(RegisterState) __);
}


/// Adds pattern-matching-related methods to [RegisterState].
extension RegisterStatePatterns on RegisterState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _RegisterStateInitial value)?  initial,TResult Function( _RegisterStateLoading value)?  loading,TResult Function( _RegisterStateSuccess value)?  success,TResult Function( _RegisterStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _RegisterStateInitial() when initial != null:
return initial(_that);case _RegisterStateLoading() when loading != null:
return loading(_that);case _RegisterStateSuccess() when success != null:
return success(_that);case _RegisterStateError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _RegisterStateInitial value)  initial,required TResult Function( _RegisterStateLoading value)  loading,required TResult Function( _RegisterStateSuccess value)  success,required TResult Function( _RegisterStateError value)  error,}){
final _that = this;
switch (_that) {
case _RegisterStateInitial():
return initial(_that);case _RegisterStateLoading():
return loading(_that);case _RegisterStateSuccess():
return success(_that);case _RegisterStateError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _RegisterStateInitial value)?  initial,TResult? Function( _RegisterStateLoading value)?  loading,TResult? Function( _RegisterStateSuccess value)?  success,TResult? Function( _RegisterStateError value)?  error,}){
final _that = this;
switch (_that) {
case _RegisterStateInitial() when initial != null:
return initial(_that);case _RegisterStateLoading() when loading != null:
return loading(_that);case _RegisterStateSuccess() when success != null:
return success(_that);case _RegisterStateError() when error != null:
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
case _RegisterStateInitial() when initial != null:
return initial();case _RegisterStateLoading() when loading != null:
return loading();case _RegisterStateSuccess() when success != null:
return success();case _RegisterStateError() when error != null:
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
case _RegisterStateInitial():
return initial();case _RegisterStateLoading():
return loading();case _RegisterStateSuccess():
return success();case _RegisterStateError():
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
case _RegisterStateInitial() when initial != null:
return initial();case _RegisterStateLoading() when loading != null:
return loading();case _RegisterStateSuccess() when success != null:
return success();case _RegisterStateError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _RegisterStateInitial implements RegisterState {
  const _RegisterStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterState.initial()';
}


}




/// @nodoc


class _RegisterStateLoading implements RegisterState {
  const _RegisterStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterState.loading()';
}


}




/// @nodoc


class _RegisterStateSuccess implements RegisterState {
  const _RegisterStateSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterStateSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'RegisterState.success()';
}


}




/// @nodoc


class _RegisterStateError implements RegisterState {
  const _RegisterStateError(this.failure);
  

 final  Failure failure;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$RegisterStateErrorCopyWith<_RegisterStateError> get copyWith => __$RegisterStateErrorCopyWithImpl<_RegisterStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _RegisterStateError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'RegisterState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$RegisterStateErrorCopyWith<$Res> implements $RegisterStateCopyWith<$Res> {
  factory _$RegisterStateErrorCopyWith(_RegisterStateError value, $Res Function(_RegisterStateError) _then) = __$RegisterStateErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$RegisterStateErrorCopyWithImpl<$Res>
    implements _$RegisterStateErrorCopyWith<$Res> {
  __$RegisterStateErrorCopyWithImpl(this._self, this._then);

  final _RegisterStateError _self;
  final $Res Function(_RegisterStateError) _then;

/// Create a copy of RegisterState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_RegisterStateError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
