import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/auth/presentation/provider/auth_notifier.dart';
import 'package:ecomm/features/profile/di/profile_di.dart';
import 'package:ecomm/features/profile/presentation/provider/state/profile_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final profileNotifierProvider = NotifierProvider<ProfileNotifier, ProfileState>(
  ProfileNotifier.new,
);

class ProfileNotifier extends Notifier<ProfileState> {
  @override
  ProfileState build() => ProfileState();

  /// Fetches profile for the currently logged-in user.
  /// Retrieves userId from cache before fetching from Firestore.
  Future<void> fetchProfile() async {
    state = state.copyWith(
      fetchProfileState: const FetchProfileState.loading(),
    );

    final userId = ref.read(authNotifierProvider).cachedUserId;
    if (userId == null) return;

    final result = await ref.read(providerOfFetchProfileUsecase)(
      params: userId,
    );

    result.fold(
      (l) =>
          state = state.copyWith(fetchProfileState: FetchProfileState.error(l)),
      (r) => state = state.copyWith(
        fetchProfileState: FetchProfileState.success(r),
      ),
    );
  }

  /// Updates profile fields for the currently logged-in user.
  /// On success, updates the existing fetched user in state directly
  /// without refetching from Firestore.
  Future<void> updateProfile({
    required String fullName,
    required String email,
  }) async {
    state = state.copyWith(
      updateProfileState: const UpdateProfileState.loading(),
    );

    // Get current user from fetch state to retain unchanged fields
    final currentUser = state.fetchProfileState.maybeWhen(
      success: (user) => user,
      orElse: () => null,
    );

    if (currentUser == null) {
      state = state.copyWith(
        updateProfileState: UpdateProfileState.error(
          ServerFailure('No profile loaded to update'),
        ),
      );
      return;
    }

    final updatedUser = currentUser.copyWith(fullName: fullName, email: email);

    final result = await ref.read(providerOfUpdateProfileUsecase)(
      params: updatedUser,
    );

    result.fold(
      (l) => state = state.copyWith(
        updateProfileState: UpdateProfileState.error(l),
      ),
      (_) {
        // Update fetch state with new user data — no need to refetch
        state = state.copyWith(
          updateProfileState: const UpdateProfileState.success(),
          fetchProfileState: FetchProfileState.success(updatedUser),
        );
      },
    );
  }

  /// Resets update state back to initial.
  /// Call this after showing a success/error snackbar in the UI.
  void resetUpdateState() {
    state = state.copyWith(
      updateProfileState: const UpdateProfileState.initial(),
    );
  }
}
