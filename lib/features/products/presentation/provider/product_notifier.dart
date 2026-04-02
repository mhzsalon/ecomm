import 'package:ecomm/features/products/di/product_di.dart';
import 'package:ecomm/features/products/presentation/provider/state/product_state.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final productNotifierProvider = NotifierProvider<ProductNotifier, ProductState>(
  ProductNotifier.new,
);

class ProductNotifier extends Notifier<ProductState> {
  @override
  ProductState build() {
    Future.microtask(() => fetchProducts());
    return ProductState();
  }

  /// Fetches all products from the remote API.
  Future<void> fetchProducts() async {
    state = state.copyWith(
      fetchProductsState: const FetchProductsState.loading(),
    );

    final result = await ref.read(providerOfFetchProductsUsecase)();

    result.fold(
      (l) => state = state.copyWith(
        fetchProductsState: FetchProductsState.error(l),
      ),
      (r) => state = state.copyWith(
        allProducts: r, // cache the full list
        fetchProductsState: FetchProductsState.success(r),
      ),
    );
  }

  /// Filters products by search query on the already fetched list.
  /// No API call needed — filters in memory for instant UI response.
  void searchProducts(String query) {
    final all = state.allProducts;
    if (all.isEmpty) return; // no products loaded yet

    if (query.isEmpty) {
      // Restore full list when query is cleared
      state = state.copyWith(
        fetchProductsState: FetchProductsState.success(all),
      );
      return;
    }

    final filtered = all
        .where((e) => e.name.toLowerCase().contains(query.toLowerCase()))
        .toList();

    state = state.copyWith(
      fetchProductsState: FetchProductsState.success(filtered),
    );
  }
}
