import 'package:cached_network_image/cached_network_image.dart';
import 'package:ecomm/core/extension/number_extension.dart';
import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/helper/app_dialog_helper.dart';
import 'package:ecomm/core/widgets/app_button.dart';
import 'package:ecomm/core/widgets/image_placeholder.dart';
import 'package:ecomm/core/widgets/login_required_dialog.dart';
import 'package:ecomm/features/auth/presentation/provider/auth_notifier.dart';
import 'package:ecomm/features/cart/presentation/provider/cart_notifier.dart';
import 'package:ecomm/features/cart/presentation/provider/state/cart_state.dart';
import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:ecomm/features/products/presentation/widgets/quantity_button.dart';
import 'package:ecomm/features/products/presentation/widgets/rating_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailScreen extends ConsumerStatefulWidget {
  const ProductDetailScreen({super.key, required this.product});

  final ProductEntity product;

  @override
  ConsumerState<ProductDetailScreen> createState() =>
      _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  int _quantity = 1;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final product = widget.product;
    _listenToStateChange();
    return Scaffold(
      appBar: AppBar(),
      bottomNavigationBar: Container(
        padding: EdgeInsets.fromLTRB(20.w, 14.h, 20.w, 24.h),
        decoration: BoxDecoration(
          color: theme.colorScheme.surface,
          boxShadow: const [
            BoxShadow(
              color: AppColors.shadow,
              blurRadius: 18,
              offset: Offset(0, -4),
            ),
          ],
        ),
        child: Row(
          children: [
            _quantityControl(),
            SizedBox(width: 24.w),
            Expanded(
              child: AppButton(
                label: 'Add to Cart',
                gradient: AppColors.primaryGradient,
                height: 56.h,
                borderRadius: 18.r,
                onPressed: _addToCart,
              ),
            ),
          ],
        ),
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.fromLTRB(20.w, 8.h, 20.w, 24.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _productImageBuilder(),
            SizedBox(height: 24.h),
            _categoryChip(),
            SizedBox(height: 16.h),

            // ─── title ─────────────────────────────────────────────
            Text(
              product.name,
              style: theme.textTheme.headlineMedium?.copyWith(
                fontSize: 30.sp,
                fontWeight: FontWeight.w800,
                height: 1.15,
              ),
            ),
            SizedBox(height: 14.h),

            // ─── Price and rating ─────────────────────────────────────────────
            Row(
              children: [
                Text(
                  product.price.asCurrency,
                  style: theme.textTheme.headlineSmall?.copyWith(
                    color: AppColors.primaryDark,
                    fontSize: 26.sp,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(width: 14.w),
                RatingWidget(rating: product.rating, size: 20),
              ],
            ),
            SizedBox(height: 28.h),

            // ─── Description ─────────────────────────────────────────────
            Text(
              'Product Details',
              style: theme.textTheme.titleLarge?.copyWith(
                fontSize: 21.sp,
                fontWeight: FontWeight.w800,
              ),
            ),
            SizedBox(height: 12.h),
            Text(
              product.description,
              style: theme.textTheme.bodyLarge?.copyWith(
                fontSize: 15.sp,
                height: 1.65,
                color: theme.textTheme.bodyMedium?.color,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _quantityControl() {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        QuantityButton(
          icon: Icons.remove_rounded,
          onPressed: _quantity > 1
              ? () {
                  setState(() {
                    _quantity--;
                  });
                }
              : null,
        ),
        SizedBox(width: 14.w),
        Text(
          '$_quantity',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontSize: 20.sp,
            fontWeight: FontWeight.w800,
          ),
        ),
        SizedBox(width: 14.w),
        QuantityButton(
          icon: Icons.add_rounded,
          onPressed: () {
            setState(() {
              _quantity++;
            });
          },
        ),
      ],
    );
  }

  Widget _productImageBuilder() {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Theme.of(context).colorScheme.surface,
        borderRadius: BorderRadius.circular(32.r),
        boxShadow: const [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: 20,
            offset: Offset(0, 12),
          ),
        ],
      ),
      padding: EdgeInsets.all(28.w),
      child: Hero(
        tag: 'product-${widget.product.productId}',
        child: SizedBox(
          height: 280.h,
          child: CachedNetworkImage(
            imageUrl: widget.product.image,
            fit: BoxFit.contain,
            placeholder: (context, url) => const ImagePlaceholder(),
            errorWidget: (context, url, error) => const ImagePlaceholder(),
          ),
        ),
      ),
    );
  }

  Widget _categoryChip() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 8.h),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(999.r),
      ),
      child: Text(
        widget.product.category,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
          color: AppColors.primaryDark,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }

  /// Add to Cart only if the user is logged in
  /// fetch cache user id and if user id is null then show a dialog box
  void _addToCart() {
    final userId = ref.read(authNotifierProvider).cachedUserId;
    if (userId == null) {
      LoginRequiredDialog.show(context);

      return;
    }
    ref
        .read(cartNotifierProvider.notifier)
        .addToCart(widget.product, _quantity);
  }

  void _listenToStateChange() {
    ref.listen(cartNotifierProvider.select((value) => value.addToCartState), (
      previous,
      next,
    ) {
      next.maybeWhen(
        orElse: () {},
        loading: () => AppDialogHelper.showLoading(context),
        success: () =>
            AppDialogHelper.showSuccess(context, "Product added to cart."),
        error: (failure) => AppDialogHelper.showError(context, failure.message),
      );
    });
  }
}
