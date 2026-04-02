import 'package:ecomm/core/error/failures.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'auth_state.freezed.dart';

@freezed
abstract class AuthState with _$AuthState {
  factory AuthState({
    @Default(LoginState.initial()) final LoginState loginState,
    @Default(RegisterState.initial()) final RegisterState registerState,
    final String? cachedUserId,
  }) = _AuthState;
}

@freezed
class LoginState with _$LoginState {
  const factory LoginState.initial() = _LoginStateInitial;
  const factory LoginState.loading() = _LoginStateLoading;
  const factory LoginState.success() = _LoginStateSuccess;
  const factory LoginState.error(Failure failure) = _LoginStateError;
}

@freezed
class RegisterState with _$RegisterState {
  const factory RegisterState.initial() = _RegisterStateInitial;
  const factory RegisterState.loading() = _RegisterStateLoading;
  const factory RegisterState.success() = _RegisterStateSuccess;
  const factory RegisterState.error(Failure failure) = _RegisterStateError;
}
