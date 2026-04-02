import 'package:ecomm/core/route/app_route_name.dart';
import 'package:ecomm/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    Future.delayed(const Duration(milliseconds: 1800), () {
      if (!mounted) return;
      context.goNamed(AppRouteName.home);
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Scaffold(
      body: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFFFFFAEF),
              AppColors.scaffoldBackground,
              Color(0xFFF9EED9),
            ],
          ),
        ),
        child: SafeArea(
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 90.w,
                  height: 90.w,
                  decoration: BoxDecoration(
                    gradient: AppColors.primaryGradient,
                    borderRadius: BorderRadius.circular(28.r),
                    boxShadow: const [
                      BoxShadow(
                        color: AppColors.shadow,
                        blurRadius: 20,
                        offset: Offset(0, 12),
                      ),
                    ],
                  ),
                  child: Center(
                    child: Text(
                      'S',
                      style: theme.textTheme.headlineMedium?.copyWith(
                        color: AppColors.textOnPrimary,
                        fontSize: 42.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                SizedBox(height: 24.h),
                Text(
                  'Ecomm',
                  style:
                      theme.appBarTheme.titleTextStyle ??
                      theme.textTheme.headlineMedium?.copyWith(
                        fontSize: 32.sp,
                        fontWeight: FontWeight.w800,
                        color: AppColors.textPrimary,
                      ),
                ),
                SizedBox(height: 10.h),
                Text(
                  'Shop smarter, faster, better.',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 15.sp),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
