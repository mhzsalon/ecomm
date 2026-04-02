import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'profile_state.freezed.dart';

@freezed
abstract class ProfileState with _$ProfileState {
  factory ProfileState({
    @Default(FetchProfileState.initial())
    final FetchProfileState fetchProfileState,

    @Default(UpdateProfileState.initial())
    final UpdateProfileState updateProfileState,
  }) = _ProfileState;
}

@freezed
class FetchProfileState with _$FetchProfileState {
  const factory FetchProfileState.initial() = _FetchProfileStateInitial;
  const factory FetchProfileState.loading() = _FetchProfileStateLoading;
  const factory FetchProfileState.success(UserEntity user) = _FetchProfileStateSuccess;
  const factory FetchProfileState.error(Failure failure) = _FetchProfileStateError;
}

@freezed
class UpdateProfileState with _$UpdateProfileState {
  const factory UpdateProfileState.initial() = _UpdateProfileStateInitial;
  const factory UpdateProfileState.loading() = _UpdateProfileStateLoading;
  const factory UpdateProfileState.success() = _UpdateProfileStateSuccess;
  const factory UpdateProfileState.error(Failure failure) = _UpdateProfileStateError;
}