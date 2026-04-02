import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class LoginBrandHeader extends StatelessWidget {
  const LoginBrandHeader({
    super.key,
    this.title = 'Welcome Back',
    this.subtitle = 'Sign in to continue shopping',
  });

  final String title;
  final String subtitle;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Column(
      children: [
        Image.asset("assets/app_logo.png", height: 64.h),
        SizedBox(height: 26.h),
        Text(
          title,
          textAlign: TextAlign.center,
          style: theme.textTheme.headlineMedium?.copyWith(
            fontSize: 34.sp,
            fontWeight: FontWeight.w800,
            color: theme.colorScheme.onSurface,
          ),
        ),
        SizedBox(height: 10.h),
        Text(
          subtitle,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyLarge?.copyWith(
            fontSize: 16.sp,
            color: theme.textTheme.bodyMedium?.color,
          ),
        ),
      ],
    );
  }
}
