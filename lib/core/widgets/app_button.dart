import 'package:ecomm/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppButton extends StatelessWidget {
  const AppButton({
    super.key,
    required this.label,
    this.onPressed,
    this.isLoading = false,
    this.height,
    this.width = double.infinity,
    this.borderRadius,
    this.gradient,
    this.backgroundColor,
    this.foregroundColor,
    this.padding,
  });

  final String label;
  final VoidCallback? onPressed;
  final bool isLoading;
  final double? height;
  final double width;
  final double? borderRadius;
  final Gradient? gradient;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null && !isLoading;
    final radius = BorderRadius.circular(borderRadius ?? 18.r);
    final textColor = foregroundColor ?? AppColors.textOnPrimary;
    final fillColor = backgroundColor ?? Theme.of(context).colorScheme.primary;

    return Opacity(
      opacity: isEnabled ? 1 : 0.7,
      child: SizedBox(
        width: width,
        height: height ?? 56.h,
        child: Material(
          color: Colors.transparent,
          borderRadius: radius,
          child: Ink(
            decoration: BoxDecoration(
              borderRadius: radius,
              color: gradient == null ? fillColor : null,
              gradient: gradient,
              boxShadow: const [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 14,
                  offset: Offset(0, 8),
                ),
              ],
            ),
            child: InkWell(
              borderRadius: radius,
              onTap: isEnabled ? onPressed : null,
              child: Padding(
                padding: padding ??
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h),
                child: Center(
                  child: isLoading
                      ? SizedBox(
                          width: 22.w,
                          height: 22.w,
                          child: CircularProgressIndicator(
                            strokeWidth: 2.4,
                            valueColor: AlwaysStoppedAnimation<Color>(textColor),
                          ),
                        )
                      : Text(
                          label,
                          style: TextStyle(
                            color: textColor,
                            fontSize: 18.sp,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
