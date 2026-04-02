import 'package:ecomm/core/extension/string_extension.dart';
import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProfileHeader extends StatelessWidget {
  const ProfileHeader({super.key, required this.user});

  final UserEntity user;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        _buildAvatar(theme),
        SizedBox(height: 18.h),
        Text(
          user.fullName.toTitleCase,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineSmall?.copyWith(
            fontSize: 28.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(height: 8.h),
        Text(
          user.email,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium?.copyWith(fontSize: 15.sp),
        ),
      ],
    );
  }

  Widget _buildAvatar(ThemeData theme) {
    return Container(
      width: 108.w,
      height: 108.w,
      decoration: BoxDecoration(
        gradient: AppColors.avatarGradient,
        shape: BoxShape.circle,
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Center(
        child: Text(
          user.fullName.initialsFromName,
          style: theme.textTheme.headlineMedium?.copyWith(
            color: AppColors.textOnPrimary,
            fontSize: 44.sp,
            fontWeight: FontWeight.w500,
          ),
        ),
      ),
    );
  }
}
