import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/widgets/image_placeholder.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:ecomm/features/products/presentation/widgets/quantity_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartItemCard extends StatelessWidget {
  const CartItemCard({
    super.key,
    required this.item,
    required this.onIncrease,
    required this.onDecrease,
    required this.onRemove,
  });

  final CartEntity item;
  final VoidCallback onIncrease;
  final VoidCallback onDecrease;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDarkMode = theme.brightness == Brightness.dark;

    return Container(
      padding: EdgeInsets.all(14.w),
      decoration: BoxDecoration(
        color: theme.colorScheme.surface,
        borderRadius: BorderRadius.circular(24.r),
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
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _imageBuilder(item.product.image),
          SizedBox(width: 14.w),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  item.product.name,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontSize: 16.sp,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                SizedBox(height: 6.h),
                Text(
                  '${item.quantity} item${item.quantity > 1 ? 's' : ''}',
                  style: theme.textTheme.bodyMedium?.copyWith(fontSize: 13.sp),
                ),
                SizedBox(height: 12.h),
                Row(
                  children: [
                    // ─── Sub total ─────────────────────────────────────────────
                    Text(
                      '\$${item.totalPrice.toStringAsFixed(2)}',
                      style: theme.textTheme.titleLarge?.copyWith(
                        fontSize: 22.sp,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                    const Spacer(),

                    // ─── Quantity Control ─────────────────────────────────────────────
                    QuantityButton(
                      icon: Icons.remove_rounded,
                      onPressed: item.quantity > 1 ? onDecrease : null,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 12.w),
                      child: Text(
                        '${item.quantity}',
                        style: theme.textTheme.titleMedium?.copyWith(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    QuantityButton(
                      icon: Icons.add_rounded,
                      onPressed: onIncrease,
                    ),
                  ],
                ),
              ],
            ),
          ),
          _deleteBtn(),
        ],
      ),
    );
  }

  Widget _deleteBtn() {
    return Align(
      alignment: Alignment.bottomCenter,
      child: InkWell(
        onTap: onRemove,
        borderRadius: BorderRadius.circular(14.r),
        child: Icon(
          Icons.delete_outline_rounded,
          color: AppColors.primaryDark,
          size: 22.sp,
        ),
      ),
    );
  }

  Widget _imageBuilder(String imageUrl) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18.r),
      child: Container(
        width: 84.w,
        height: 84.w,
        color: AppColors.secondaryBackground,
        child: CachedNetworkImage(
          imageUrl: imageUrl,
          fit: BoxFit.contain,
          errorWidget: (context, url, error) => ImagePlaceholder(),
          placeholder: (context, url) => ImagePlaceholder(),
        ),
      ),
    );
  }
}
