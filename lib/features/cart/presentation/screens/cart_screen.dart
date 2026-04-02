import 'package:ecomm/core/theme/app_colors.dart';
import 'package:ecomm/core/helper/app_dialog_helper.dart';
import 'package:ecomm/core/helper/notification_helper.dart';
import 'package:ecomm/core/widgets/error_state.dart';
import 'package:ecomm/core/widgets/loading_state.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:ecomm/features/cart/presentation/provider/cart_notifier.dart';
import 'package:ecomm/features/cart/presentation/provider/state/cart_state.dart';
import 'package:ecomm/core/widgets/empty_state.dart';
import 'package:ecomm/features/cart/presentation/widgets/cart_item_card.dart';
import 'package:ecomm/features/cart/presentation/widgets/cart_summary_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CartScreen extends ConsumerStatefulWidget {
  const CartScreen({super.key});

  @override
  ConsumerState<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends ConsumerState<CartScreen> {
  @override
  void initState() {
    super.initState();
    Future.microtask(
      () => ref.read(cartNotifierProvider.notifier).fetchCartItems(),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        _header(),
        SizedBox(height: 20.h),
        _bodyBuilder(),
      ],
    );
  }

  Widget _bodyBuilder() {
    final state = ref.watch(cartNotifierProvider);

    return Expanded(
      child: state.fetchCartState.when(
        initial: () => LoadingState(),
        loading: () => LoadingState(),
        error: (failure) => ErrorState(
          title: 'Unable to load cart',
          message: failure.message,
          onRetry: () =>
              ref.read(cartNotifierProvider.notifier).fetchCartItems(),
        ),
        success: (items) {
          if (items.isEmpty) {
            return EmptyState(
              icon: Icons.shopping_cart_checkout_rounded,
              description:
                  'Add products to your bag and they will show up here for quick checkout.',
              title: 'Your cart is empty',
            );
          }
          return LayoutBuilder(
            builder: (context, constraints) {
              final isTablet = constraints.maxWidth >= 700;

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(maxWidth: isTablet ? 760 : 560),
                  child: Column(
                    children: [
                      Expanded(
                        child: ListView.separated(
                          padding: EdgeInsets.fromLTRB(20.w, 0, 20.w, 8.h),
                          itemCount: items.length,
                          separatorBuilder: (_, __) => SizedBox(height: 16.h),
                          itemBuilder: (context, index) {
                            final item = items[index];
                            return CartItemCard(
                              item: item,
                              onIncrease: () =>
                                  _updateItem(item, item.quantity + 1),
                              onDecrease: () =>
                                  _updateItem(item, item.quantity - 1),
                              onRemove: () => ref
                                  .read(cartNotifierProvider.notifier)
                                  .deleteItem(item.id),
                            );
                          },
                        ),
                      ),
                      _checkoutSection(items),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: EdgeInsets.only(left: 20.w, right: 10.w, top: 4.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(
            'Cart',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 28.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          TextButton(
            onPressed: () =>
                ref.read(cartNotifierProvider.notifier).clearCart(),
            child: Text(
              'Clear',
              style: TextStyle(
                color: AppColors.danger,
                fontSize: 15.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _checkoutSection(List<CartEntity> items) {
    final total = items.fold<double>(0, (sum, item) => sum + item.totalPrice);
    return CartSummarySection(
      total: total,
      itemCount: items.length,
      onCheckout: _onCheckout,
    );
  }

  void _onCheckout() async {
    ref.read(cartNotifierProvider.notifier).clearCart();
    AppDialogHelper.showSuccess(context, "Order placed succefully.");
    await NotificationHelper.show(
      title: 'Order Placed!',
      body: 'Your order has been confirmed.',
    );
  }

  void _updateItem(CartEntity item, int quantity) {
    if (quantity < 1) return;
    ref.read(cartNotifierProvider.notifier).updateCartItem(item, quantity);
  }
}
