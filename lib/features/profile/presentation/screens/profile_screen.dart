import 'package:ecomm/core/route/app_route_name.dart';
import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/helper/app_dialog_helper.dart';
import 'package:ecomm/core/widgets/error_state.dart';
import 'package:ecomm/core/widgets/loading_state.dart';
import 'package:ecomm/features/auth/presentation/provider/auth_notifier.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:ecomm/features/profile/presentation/provider/profile_notifier.dart';
import 'package:ecomm/features/profile/presentation/provider/state/profile_state.dart';
import 'package:ecomm/features/profile/presentation/widgets/profile_header.dart';
import 'package:ecomm/features/profile/presentation/widgets/profile_info_tile.dart';
import 'package:ecomm/features/shared/enums/home_tab_enums.dart';
import 'package:ecomm/features/shared/providers/home_tab_provider.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProfileScreen extends ConsumerStatefulWidget {
  const ProfileScreen({super.key});

  @override
  ConsumerState<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends ConsumerState<ProfileScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(profileNotifierProvider.notifier).fetchProfile(),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final profileState = ref.watch(profileNotifierProvider);

    return Scaffold(
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: theme.brightness == Brightness.dark
                ? const [Color(0xFF221D19), AppColors.darkBackground]
                : const [Color(0xFFFFFAF2), AppColors.scaffoldBackground],
          ),
        ),
        child: SafeArea(
          child: profileState.fetchProfileState.when(
            initial: () => const LoadingState(),
            loading: () => const LoadingState(),
            error: (failure) => ErrorState(
              message: failure.message,
              onRetry: () =>
                  ref.read(profileNotifierProvider.notifier).fetchProfile(),
              title: 'Unable to load profile',
            ),
            success: _profileBuilder,
          ),
        ),
      ),
    );
  }

  Widget _profileBuilder(UserEntity user) {
    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Text(
            'Profile',
            textAlign: TextAlign.center,
            style:
                Theme.of(context).appBarTheme.titleTextStyle ??
                Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontSize: 28.sp,
                  fontWeight: FontWeight.w800,
                ),
          ),
          SizedBox(height: 40.h),
          ProfileHeader(user: user),
          SizedBox(height: 28.h),
          ProfileInfoTile(
            icon: Icons.edit_outlined,
            value: 'Edit Profile',
            trailing: Icon(
              Icons.chevron_right_rounded,
              size: 22.sp,
              color: AppColors.iconMuted,
            ),
            onTap: () =>
                context.pushNamed(AppRouteName.editProfile, extra: user),
          ),
          SizedBox(height: 24.h),
          OutlinedButton(
            onPressed: _logout,
            style: OutlinedButton.styleFrom(
              foregroundColor: AppColors.danger,
              side: const BorderSide(color: AppColors.danger),
              padding: EdgeInsets.symmetric(vertical: 16.h),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(18.r),
              ),
            ),
            child: Text(
              'Logout',
              style: TextStyle(fontSize: 16.sp, fontWeight: FontWeight.w700),
            ),
          ),
        ],
      ),
    );
  }

  Future<void> _logout() async {
    await ref.read(authNotifierProvider.notifier).logout();
    ref.read(providerOfHomeTab.notifier).updateTab(HomeTabEnums.home);
    if (!mounted) return;
    AppDialogHelper.showSuccess(context, "Logged out successfully");
  }
}
