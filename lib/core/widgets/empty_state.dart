import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class EmptyState extends StatelessWidget {
  const EmptyState({
    super.key,
    required this.icon,
    required this.title,
    required this.description,
    this.actionLabel,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String description;
  final String? actionLabel;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 86.w,
              height: 86.w,
              decoration: BoxDecoration(
                gradient: AppColors.primaryGradient,
                borderRadius: BorderRadius.circular(28.r),
              ),
              child: Icon(icon, color: AppColors.textOnPrimary, size: 40.sp),
            ),
            SizedBox(height: 22.h),
            Text(
              title,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 26.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              description,
              textAlign: TextAlign.center,
              style: theme.textTheme.bodyMedium?.copyWith(
                fontSize: 15.sp,
                height: 1.5,
              ),
            ),
            SizedBox(height: 24.h),
            if (actionLabel != null)
              AppButton(
                label: actionLabel!,
                onPressed: onAction,
                backgroundColor: Theme.of(context).colorScheme.primary,
              ),
          ],
        ),
      ),
    );
  }
}
