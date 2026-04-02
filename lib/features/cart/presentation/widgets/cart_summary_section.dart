import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/widgets/app_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartSummarySection extends StatelessWidget {
  const CartSummarySection({
    super.key,
    required this.total,
    required this.itemCount,
    this.onCheckout,
  });

  final double total;
  final int itemCount;
  final VoidCallback? onCheckout;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      margin: EdgeInsets.only(top: 8.h),
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 18.h),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        border: Border.all(
          color: isDarkMode
              ? AppColors.primary.withValues(alpha: 0.08)
              : AppColors.border,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 18,
            offset: Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: .stretch,
        children: [
          Row(
            mainAxisAlignment: .spaceBetween,
            children: [
              Text(
                'Total',
                style: theme.textTheme.bodyMedium?.copyWith(fontSize: 16.sp),
              ),
              Text(
                '\$${total.toStringAsFixed(2)}',
                style: theme.textTheme.headlineMedium?.copyWith(
                  fontSize: 24.sp,
                  fontWeight: FontWeight.w800,
                ),
              ),
            ],
          ),
          SizedBox(height: 6.h),
          Text(
            '$itemCount item${itemCount == 1 ? '' : 's'} in your bag',
            style: theme.textTheme.bodySmall?.copyWith(fontSize: 13.sp),
          ),
          SizedBox(height: 18.h),
          AppButton(
            label: 'Checkout',
            onPressed: onCheckout,
            gradient: AppColors.primaryGradient,
            height: 50.h,
            borderRadius: 18.r,
          ),
        ],
      ),
    );
  }
}
