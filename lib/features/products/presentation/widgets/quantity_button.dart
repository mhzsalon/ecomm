import 'package:ecomm/core/theme/app_colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuantityButton extends StatelessWidget {
  const QuantityButton({
    super.key,
    required this.icon,
    required this.onPressed,
  });

  final IconData icon;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final isEnabled = onPressed != null;

    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onPressed,
        borderRadius: BorderRadius.circular(12.r),
        child: Ink(
          width: 30.w,
          height: 30.w,
          decoration: BoxDecoration(
            color: isEnabled
                ? Theme.of(context).colorScheme.surface
                : AppColors.secondaryBackground,
            borderRadius: BorderRadius.circular(12.r),
            border: Border.all(color: AppColors.border),
          ),
          child: Icon(
            icon,
            size: 20.sp,
            color: isEnabled
                ? Theme.of(context).colorScheme.onSurface
                : AppColors.iconMuted,
          ),
        ),
      ),
    );
  }
}
