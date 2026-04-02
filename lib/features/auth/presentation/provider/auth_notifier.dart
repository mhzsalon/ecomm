import 'package:ecomm/features/auth/di/auth_di.dart';
import 'package:ecomm/features/auth/domain/usecases/login_usecase.dart';
import 'package:ecomm/features/auth/domain/usecases/register_usecase.dart';
import 'package:ecomm/features/auth/presentation/provider/state/auth_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final authNotifierProvider = NotifierProvider<AuthNotifier, AuthState>(
  AuthNotifier.new,
);

class AuthNotifier extends Notifier<AuthState> {
  @override
  AuthState build() => AuthState();

  /// Called once on app start to restore session from local cache.
  /// If userId exists in Hive, user stays logged in without re-authenticating.
  Future<void> initAuth() async {
    final result = await ref.read(providerOfGetCachedUserIdUsecase)();
    result.fold(
      (_) => null, // no cached session — user needs to login
      (userId) => state = state.copyWith(cachedUserId: userId),
    );
  }

  /// Logs in user and caches userId in state on success
  Future<void> login(LoginParams params) async {
    state = state.copyWith(loginState: const LoginState.loading());

    final result = await ref.read(providerOfLoginUsecase)(params: params);

    result.fold(
      (l) => state = state.copyWith(loginState: LoginState.error(l)),
      (userId) => state = state.copyWith(
        loginState: const LoginState.success(),
        cachedUserId: userId,
      ),
    );
  }

  /// Registers user and caches userId in state on success
  Future<void> register(RegisterParams params) async {
    state = state.copyWith(registerState: const RegisterState.loading());

    final result = await ref.read(providerOfRegisterUsecase)(params: params);

    result.fold(
      (l) => state = state.copyWith(registerState: RegisterState.error(l)),
      (userId) => state = state.copyWith(
        registerState: const RegisterState.success(),
        cachedUserId: userId,
      ),
    );
  }

  /// Logs out user, clears Firebase session and cached userId
  Future<void> logout() async {
    final result = await ref.read(providerOfLogoutUsecase)();

    result.fold(
      (l) => null, // logout failure is silent — optionally handle
      (_) => state = state.copyWith(
        cachedUserId: null,
        loginState: const LoginState.initial(),
        registerState: const RegisterState.initial(),
      ),
    );
  }

  /// Resets login state — call after showing error snackbar in UI
  void resetLoginState() {
    state = state.copyWith(loginState: const LoginState.initial());
  }

  /// Resets register state — call after showing error snackbar in UI
  void resetRegisterState() {
    state = state.copyWith(registerState: const RegisterState.initial());
  }
}
