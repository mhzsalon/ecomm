import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/auth/presentation/provider/auth_notifier.dart';
import 'package:ecomm/features/cart/di/cart_di.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:ecomm/features/cart/domain/usecase/add_cart_usecase.dart';
import 'package:ecomm/features/cart/presentation/provider/state/cart_state.dart';
import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final cartNotifierProvider = NotifierProvider<CartNotifier, CartState>(
  CartNotifier.new,
);

class CartNotifier extends Notifier<CartState> {
  @override
  CartState build() => CartState();

  /// Fetches cart items for the currently logged-in user.
  Future<void> fetchCartItems() async {
    state = state.copyWith(fetchCartState: const FetchCartListState.loading());

    /// Retrieves userId from cache via usecase
    final userId = ref.read(authNotifierProvider).cachedUserId;
    if (userId == null) {
      state = state.copyWith(
        fetchCartState: FetchCartListState.error(CacheFailure()),
      );
      return;
    }

    // if no userId, user is not logged in
    final result = await ref.read(fetchCartUsecaseProvider)(params: userId);
    result.fold(
      (l) =>
          state = state.copyWith(fetchCartState: FetchCartListState.error(l)),
      (r) =>
          state = state.copyWith(fetchCartState: FetchCartListState.success(r)),
    );
  }

  /// Adds a product to the cart for the currently logged-in user.
  Future<void> addToCart(ProductEntity product, int quantity) async {
    state = state.copyWith(addToCartState: const AddToCartState.loading());

    final userId = ref.read(authNotifierProvider).cachedUserId;
    if (userId == null) {
      state = state.copyWith(
        addToCartState: AddToCartState.error(CacheFailure()),
      );
      return;
    }
    final result = await ref.read(addCartUsecaseProvider)(
      params: CartParams(userId: userId, product: product, quantity: quantity),
    );

    result.fold(
      (l) => state = state.copyWith(addToCartState: AddToCartState.error(l)),
      (_) {
        state = state.copyWith(addToCartState: const AddToCartState.success());
        // Refresh cart list to include newly added item at correct sort position
        // fetchCartItems();
      },
    );
  }

  /// Deletes a cart item by id.
  /// Mutates the existing success list directly — no loading state needed.
  Future<void> deleteItem(String id) async {
    final result = await ref.read(deleteCartItemUsecaseProvider)(params: id);

    result.fold(
      (l) =>
          state = state.copyWith(fetchCartState: FetchCartListState.error(l)),
      (_) {
        state.fetchCartState.maybeWhen(
          success: (items) {
            final updated = items.where((e) => e.id != id).toList();
            state = state.copyWith(
              fetchCartState: FetchCartListState.success(updated),
            );
          },
          orElse: () {},
        );
      },
    );
  }

  /// Updates quantity and recalculates totalPrice for a cart item.
  /// Mutates the existing success list directly — no loading state needed.
  Future<void> updateCartItem(CartEntity item, int quantity) async {
    // Compute updated item
    final updatedItem = item.copyWith(
      quantity: quantity,
      totalPrice: quantity * item.product.price,
    );

    final result = await ref.read(updateCartItemUsecaseProvider)(
      params: updatedItem,
    );

    result.fold(
      (l) =>
          state = state.copyWith(fetchCartState: FetchCartListState.error(l)),
      (_) {
        // Replace old item with updated item in list without refetching
        state.fetchCartState.maybeWhen(
          success: (items) {
            final updated = items
                .map((e) => e.id == item.id ? updatedItem : e)
                .toList();
            state = state.copyWith(
              fetchCartState: FetchCartListState.success(updated),
            );
          },
          orElse: () {},
        );
      },
    );
  }

  /// Clears all cart items.
  Future<void> clearCart() async {
    final result = await ref.read(clearCartUsecaseProvider).call();

    result.fold(
      (l) =>
          state = state.copyWith(fetchCartState: FetchCartListState.error(l)),
      // Reset to empty list — no need to refetch
      (_) => state = state.copyWith(
        fetchCartState: const FetchCartListState.success([]),
      ),
    );
  }
}
