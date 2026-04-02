// GENERATED CODE - DO NOT MODIFY BY HAND
// coverage:ignore-file
// ignore_for_file: type=lint
// ignore_for_file: unused_element, deprecated_member_use, deprecated_member_use_from_same_package, use_function_type_syntax_for_parameters, unnecessary_const, avoid_init_to_null, invalid_override_different_default_values_named, prefer_expression_function_bodies, annotate_overrides, invalid_annotation_target, unnecessary_question_mark

part of 'profile_state.dart';

// **************************************************************************
// FreezedGenerator
// **************************************************************************

// dart format off
T _$identity<T>(T value) => value;
/// @nodoc
mixin _$ProfileState {

 FetchProfileState get fetchProfileState; UpdateProfileState get updateProfileState;
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
$ProfileStateCopyWith<ProfileState> get copyWith => _$ProfileStateCopyWithImpl<ProfileState>(this as ProfileState, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is ProfileState&&(identical(other.fetchProfileState, fetchProfileState) || other.fetchProfileState == fetchProfileState)&&(identical(other.updateProfileState, updateProfileState) || other.updateProfileState == updateProfileState));
}


@override
int get hashCode => Object.hash(runtimeType,fetchProfileState,updateProfileState);

@override
String toString() {
  return 'ProfileState(fetchProfileState: $fetchProfileState, updateProfileState: $updateProfileState)';
}


}

/// @nodoc
abstract mixin class $ProfileStateCopyWith<$Res>  {
  factory $ProfileStateCopyWith(ProfileState value, $Res Function(ProfileState) _then) = _$ProfileStateCopyWithImpl;
@useResult
$Res call({
 FetchProfileState fetchProfileState, UpdateProfileState updateProfileState
});


$FetchProfileStateCopyWith<$Res> get fetchProfileState;$UpdateProfileStateCopyWith<$Res> get updateProfileState;

}
/// @nodoc
class _$ProfileStateCopyWithImpl<$Res>
    implements $ProfileStateCopyWith<$Res> {
  _$ProfileStateCopyWithImpl(this._self, this._then);

  final ProfileState _self;
  final $Res Function(ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') @override $Res call({Object? fetchProfileState = null,Object? updateProfileState = null,}) {
  return _then(_self.copyWith(
fetchProfileState: null == fetchProfileState ? _self.fetchProfileState : fetchProfileState // ignore: cast_nullable_to_non_nullable
as FetchProfileState,updateProfileState: null == updateProfileState ? _self.updateProfileState : updateProfileState // ignore: cast_nullable_to_non_nullable
as UpdateProfileState,
  ));
}
/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FetchProfileStateCopyWith<$Res> get fetchProfileState {
  
  return $FetchProfileStateCopyWith<$Res>(_self.fetchProfileState, (value) {
    return _then(_self.copyWith(fetchProfileState: value));
  });
}/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdateProfileStateCopyWith<$Res> get updateProfileState {
  
  return $UpdateProfileStateCopyWith<$Res>(_self.updateProfileState, (value) {
    return _then(_self.copyWith(updateProfileState: value));
  });
}
}


/// Adds pattern-matching-related methods to [ProfileState].
extension ProfileStatePatterns on ProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>(TResult Function( _ProfileState value)?  $default,{required TResult orElse(),}){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>(TResult Function( _ProfileState value)  $default,){
final _that = this;
switch (_that) {
case _ProfileState():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>(TResult? Function( _ProfileState value)?  $default,){
final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>(TResult Function( FetchProfileState fetchProfileState,  UpdateProfileState updateProfileState)?  $default,{required TResult orElse(),}) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.fetchProfileState,_that.updateProfileState);case _:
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

@optionalTypeArgs TResult when<TResult extends Object?>(TResult Function( FetchProfileState fetchProfileState,  UpdateProfileState updateProfileState)  $default,) {final _that = this;
switch (_that) {
case _ProfileState():
return $default(_that.fetchProfileState,_that.updateProfileState);case _:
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>(TResult? Function( FetchProfileState fetchProfileState,  UpdateProfileState updateProfileState)?  $default,) {final _that = this;
switch (_that) {
case _ProfileState() when $default != null:
return $default(_that.fetchProfileState,_that.updateProfileState);case _:
  return null;

}
}

}

/// @nodoc


class _ProfileState implements ProfileState {
   _ProfileState({this.fetchProfileState = const FetchProfileState.initial(), this.updateProfileState = const UpdateProfileState.initial()});
  

@override@JsonKey() final  FetchProfileState fetchProfileState;
@override@JsonKey() final  UpdateProfileState updateProfileState;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$ProfileStateCopyWith<_ProfileState> get copyWith => __$ProfileStateCopyWithImpl<_ProfileState>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _ProfileState&&(identical(other.fetchProfileState, fetchProfileState) || other.fetchProfileState == fetchProfileState)&&(identical(other.updateProfileState, updateProfileState) || other.updateProfileState == updateProfileState));
}


@override
int get hashCode => Object.hash(runtimeType,fetchProfileState,updateProfileState);

@override
String toString() {
  return 'ProfileState(fetchProfileState: $fetchProfileState, updateProfileState: $updateProfileState)';
}


}

/// @nodoc
abstract mixin class _$ProfileStateCopyWith<$Res> implements $ProfileStateCopyWith<$Res> {
  factory _$ProfileStateCopyWith(_ProfileState value, $Res Function(_ProfileState) _then) = __$ProfileStateCopyWithImpl;
@override @useResult
$Res call({
 FetchProfileState fetchProfileState, UpdateProfileState updateProfileState
});


@override $FetchProfileStateCopyWith<$Res> get fetchProfileState;@override $UpdateProfileStateCopyWith<$Res> get updateProfileState;

}
/// @nodoc
class __$ProfileStateCopyWithImpl<$Res>
    implements _$ProfileStateCopyWith<$Res> {
  __$ProfileStateCopyWithImpl(this._self, this._then);

  final _ProfileState _self;
  final $Res Function(_ProfileState) _then;

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override @pragma('vm:prefer-inline') $Res call({Object? fetchProfileState = null,Object? updateProfileState = null,}) {
  return _then(_ProfileState(
fetchProfileState: null == fetchProfileState ? _self.fetchProfileState : fetchProfileState // ignore: cast_nullable_to_non_nullable
as FetchProfileState,updateProfileState: null == updateProfileState ? _self.updateProfileState : updateProfileState // ignore: cast_nullable_to_non_nullable
as UpdateProfileState,
  ));
}

/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$FetchProfileStateCopyWith<$Res> get fetchProfileState {
  
  return $FetchProfileStateCopyWith<$Res>(_self.fetchProfileState, (value) {
    return _then(_self.copyWith(fetchProfileState: value));
  });
}/// Create a copy of ProfileState
/// with the given fields replaced by the non-null parameter values.
@override
@pragma('vm:prefer-inline')
$UpdateProfileStateCopyWith<$Res> get updateProfileState {
  
  return $UpdateProfileStateCopyWith<$Res>(_self.updateProfileState, (value) {
    return _then(_self.copyWith(updateProfileState: value));
  });
}
}

/// @nodoc
mixin _$FetchProfileState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is FetchProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchProfileState()';
}


}

/// @nodoc
class $FetchProfileStateCopyWith<$Res>  {
$FetchProfileStateCopyWith(FetchProfileState _, $Res Function(FetchProfileState) __);
}


/// Adds pattern-matching-related methods to [FetchProfileState].
extension FetchProfileStatePatterns on FetchProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _FetchProfileStateInitial value)?  initial,TResult Function( _FetchProfileStateLoading value)?  loading,TResult Function( _FetchProfileStateSuccess value)?  success,TResult Function( _FetchProfileStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _FetchProfileStateInitial() when initial != null:
return initial(_that);case _FetchProfileStateLoading() when loading != null:
return loading(_that);case _FetchProfileStateSuccess() when success != null:
return success(_that);case _FetchProfileStateError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _FetchProfileStateInitial value)  initial,required TResult Function( _FetchProfileStateLoading value)  loading,required TResult Function( _FetchProfileStateSuccess value)  success,required TResult Function( _FetchProfileStateError value)  error,}){
final _that = this;
switch (_that) {
case _FetchProfileStateInitial():
return initial(_that);case _FetchProfileStateLoading():
return loading(_that);case _FetchProfileStateSuccess():
return success(_that);case _FetchProfileStateError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _FetchProfileStateInitial value)?  initial,TResult? Function( _FetchProfileStateLoading value)?  loading,TResult? Function( _FetchProfileStateSuccess value)?  success,TResult? Function( _FetchProfileStateError value)?  error,}){
final _that = this;
switch (_that) {
case _FetchProfileStateInitial() when initial != null:
return initial(_that);case _FetchProfileStateLoading() when loading != null:
return loading(_that);case _FetchProfileStateSuccess() when success != null:
return success(_that);case _FetchProfileStateError() when error != null:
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

@optionalTypeArgs TResult maybeWhen<TResult extends Object?>({TResult Function()?  initial,TResult Function()?  loading,TResult Function( UserEntity user)?  success,TResult Function( Failure failure)?  error,required TResult orElse(),}) {final _that = this;
switch (_that) {
case _FetchProfileStateInitial() when initial != null:
return initial();case _FetchProfileStateLoading() when loading != null:
return loading();case _FetchProfileStateSuccess() when success != null:
return success(_that.user);case _FetchProfileStateError() when error != null:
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

@optionalTypeArgs TResult when<TResult extends Object?>({required TResult Function()  initial,required TResult Function()  loading,required TResult Function( UserEntity user)  success,required TResult Function( Failure failure)  error,}) {final _that = this;
switch (_that) {
case _FetchProfileStateInitial():
return initial();case _FetchProfileStateLoading():
return loading();case _FetchProfileStateSuccess():
return success(_that.user);case _FetchProfileStateError():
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

@optionalTypeArgs TResult? whenOrNull<TResult extends Object?>({TResult? Function()?  initial,TResult? Function()?  loading,TResult? Function( UserEntity user)?  success,TResult? Function( Failure failure)?  error,}) {final _that = this;
switch (_that) {
case _FetchProfileStateInitial() when initial != null:
return initial();case _FetchProfileStateLoading() when loading != null:
return loading();case _FetchProfileStateSuccess() when success != null:
return success(_that.user);case _FetchProfileStateError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _FetchProfileStateInitial implements FetchProfileState {
  const _FetchProfileStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchProfileStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchProfileState.initial()';
}


}




/// @nodoc


class _FetchProfileStateLoading implements FetchProfileState {
  const _FetchProfileStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchProfileStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'FetchProfileState.loading()';
}


}




/// @nodoc


class _FetchProfileStateSuccess implements FetchProfileState {
  const _FetchProfileStateSuccess(this.user);
  

 final  UserEntity user;

/// Create a copy of FetchProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchProfileStateSuccessCopyWith<_FetchProfileStateSuccess> get copyWith => __$FetchProfileStateSuccessCopyWithImpl<_FetchProfileStateSuccess>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchProfileStateSuccess&&(identical(other.user, user) || other.user == user));
}


@override
int get hashCode => Object.hash(runtimeType,user);

@override
String toString() {
  return 'FetchProfileState.success(user: $user)';
}


}

/// @nodoc
abstract mixin class _$FetchProfileStateSuccessCopyWith<$Res> implements $FetchProfileStateCopyWith<$Res> {
  factory _$FetchProfileStateSuccessCopyWith(_FetchProfileStateSuccess value, $Res Function(_FetchProfileStateSuccess) _then) = __$FetchProfileStateSuccessCopyWithImpl;
@useResult
$Res call({
 UserEntity user
});




}
/// @nodoc
class __$FetchProfileStateSuccessCopyWithImpl<$Res>
    implements _$FetchProfileStateSuccessCopyWith<$Res> {
  __$FetchProfileStateSuccessCopyWithImpl(this._self, this._then);

  final _FetchProfileStateSuccess _self;
  final $Res Function(_FetchProfileStateSuccess) _then;

/// Create a copy of FetchProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? user = null,}) {
  return _then(_FetchProfileStateSuccess(
null == user ? _self.user : user // ignore: cast_nullable_to_non_nullable
as UserEntity,
  ));
}


}

/// @nodoc


class _FetchProfileStateError implements FetchProfileState {
  const _FetchProfileStateError(this.failure);
  

 final  Failure failure;

/// Create a copy of FetchProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$FetchProfileStateErrorCopyWith<_FetchProfileStateError> get copyWith => __$FetchProfileStateErrorCopyWithImpl<_FetchProfileStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _FetchProfileStateError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'FetchProfileState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$FetchProfileStateErrorCopyWith<$Res> implements $FetchProfileStateCopyWith<$Res> {
  factory _$FetchProfileStateErrorCopyWith(_FetchProfileStateError value, $Res Function(_FetchProfileStateError) _then) = __$FetchProfileStateErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$FetchProfileStateErrorCopyWithImpl<$Res>
    implements _$FetchProfileStateErrorCopyWith<$Res> {
  __$FetchProfileStateErrorCopyWithImpl(this._self, this._then);

  final _FetchProfileStateError _self;
  final $Res Function(_FetchProfileStateError) _then;

/// Create a copy of FetchProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_FetchProfileStateError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

/// @nodoc
mixin _$UpdateProfileState {





@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is UpdateProfileState);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProfileState()';
}


}

/// @nodoc
class $UpdateProfileStateCopyWith<$Res>  {
$UpdateProfileStateCopyWith(UpdateProfileState _, $Res Function(UpdateProfileState) __);
}


/// Adds pattern-matching-related methods to [UpdateProfileState].
extension UpdateProfileStatePatterns on UpdateProfileState {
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

@optionalTypeArgs TResult maybeMap<TResult extends Object?>({TResult Function( _UpdateProfileStateInitial value)?  initial,TResult Function( _UpdateProfileStateLoading value)?  loading,TResult Function( _UpdateProfileStateSuccess value)?  success,TResult Function( _UpdateProfileStateError value)?  error,required TResult orElse(),}){
final _that = this;
switch (_that) {
case _UpdateProfileStateInitial() when initial != null:
return initial(_that);case _UpdateProfileStateLoading() when loading != null:
return loading(_that);case _UpdateProfileStateSuccess() when success != null:
return success(_that);case _UpdateProfileStateError() when error != null:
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

@optionalTypeArgs TResult map<TResult extends Object?>({required TResult Function( _UpdateProfileStateInitial value)  initial,required TResult Function( _UpdateProfileStateLoading value)  loading,required TResult Function( _UpdateProfileStateSuccess value)  success,required TResult Function( _UpdateProfileStateError value)  error,}){
final _that = this;
switch (_that) {
case _UpdateProfileStateInitial():
return initial(_that);case _UpdateProfileStateLoading():
return loading(_that);case _UpdateProfileStateSuccess():
return success(_that);case _UpdateProfileStateError():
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

@optionalTypeArgs TResult? mapOrNull<TResult extends Object?>({TResult? Function( _UpdateProfileStateInitial value)?  initial,TResult? Function( _UpdateProfileStateLoading value)?  loading,TResult? Function( _UpdateProfileStateSuccess value)?  success,TResult? Function( _UpdateProfileStateError value)?  error,}){
final _that = this;
switch (_that) {
case _UpdateProfileStateInitial() when initial != null:
return initial(_that);case _UpdateProfileStateLoading() when loading != null:
return loading(_that);case _UpdateProfileStateSuccess() when success != null:
return success(_that);case _UpdateProfileStateError() when error != null:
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
case _UpdateProfileStateInitial() when initial != null:
return initial();case _UpdateProfileStateLoading() when loading != null:
return loading();case _UpdateProfileStateSuccess() when success != null:
return success();case _UpdateProfileStateError() when error != null:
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
case _UpdateProfileStateInitial():
return initial();case _UpdateProfileStateLoading():
return loading();case _UpdateProfileStateSuccess():
return success();case _UpdateProfileStateError():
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
case _UpdateProfileStateInitial() when initial != null:
return initial();case _UpdateProfileStateLoading() when loading != null:
return loading();case _UpdateProfileStateSuccess() when success != null:
return success();case _UpdateProfileStateError() when error != null:
return error(_that.failure);case _:
  return null;

}
}

}

/// @nodoc


class _UpdateProfileStateInitial implements UpdateProfileState {
  const _UpdateProfileStateInitial();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfileStateInitial);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProfileState.initial()';
}


}




/// @nodoc


class _UpdateProfileStateLoading implements UpdateProfileState {
  const _UpdateProfileStateLoading();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfileStateLoading);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProfileState.loading()';
}


}




/// @nodoc


class _UpdateProfileStateSuccess implements UpdateProfileState {
  const _UpdateProfileStateSuccess();
  






@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfileStateSuccess);
}


@override
int get hashCode => runtimeType.hashCode;

@override
String toString() {
  return 'UpdateProfileState.success()';
}


}




/// @nodoc


class _UpdateProfileStateError implements UpdateProfileState {
  const _UpdateProfileStateError(this.failure);
  

 final  Failure failure;

/// Create a copy of UpdateProfileState
/// with the given fields replaced by the non-null parameter values.
@JsonKey(includeFromJson: false, includeToJson: false)
@pragma('vm:prefer-inline')
_$UpdateProfileStateErrorCopyWith<_UpdateProfileStateError> get copyWith => __$UpdateProfileStateErrorCopyWithImpl<_UpdateProfileStateError>(this, _$identity);



@override
bool operator ==(Object other) {
  return identical(this, other) || (other.runtimeType == runtimeType&&other is _UpdateProfileStateError&&(identical(other.failure, failure) || other.failure == failure));
}


@override
int get hashCode => Object.hash(runtimeType,failure);

@override
String toString() {
  return 'UpdateProfileState.error(failure: $failure)';
}


}

/// @nodoc
abstract mixin class _$UpdateProfileStateErrorCopyWith<$Res> implements $UpdateProfileStateCopyWith<$Res> {
  factory _$UpdateProfileStateErrorCopyWith(_UpdateProfileStateError value, $Res Function(_UpdateProfileStateError) _then) = __$UpdateProfileStateErrorCopyWithImpl;
@useResult
$Res call({
 Failure failure
});




}
/// @nodoc
class __$UpdateProfileStateErrorCopyWithImpl<$Res>
    implements _$UpdateProfileStateErrorCopyWith<$Res> {
  __$UpdateProfileStateErrorCopyWithImpl(this._self, this._then);

  final _UpdateProfileStateError _self;
  final $Res Function(_UpdateProfileStateError) _then;

/// Create a copy of UpdateProfileState
/// with the given fields replaced by the non-null parameter values.
@pragma('vm:prefer-inline') $Res call({Object? failure = null,}) {
  return _then(_UpdateProfileStateError(
null == failure ? _self.failure : failure // ignore: cast_nullable_to_non_nullable
as Failure,
  ));
}


}

// dart format on
