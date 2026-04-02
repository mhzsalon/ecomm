import 'package:ecomm/core/route/app_route_name.dart';
import 'package:ecomm/core/utils/size_util.dart';
import 'package:ecomm/core/widgets/empty_state.dart';
import 'package:ecomm/core/widgets/error_state.dart';
import 'package:ecomm/core/widgets/loading_state.dart';
import 'package:ecomm/features/products/presentation/provider/product_notifier.dart';
import 'package:ecomm/features/products/presentation/provider/state/product_state.dart';
import 'package:ecomm/features/products/presentation/widgets/product_card.dart';
import 'package:ecomm/features/products/presentation/widgets/product_search_field.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ConsumerState<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends ConsumerState<ProductsScreen> {
  final _searchController = TextEditingController();

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    ref.listen<ProductState>(productNotifierProvider, (previous, next) {
      next.fetchProductsState.whenOrNull(
        error: (failure) {
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(failure.message)));
        },
      );
    });

    final state = ref.watch(productNotifierProvider);

    return Padding(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 0.h),
      child: Column(
        children: [
          Text(
            'Discover',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontSize: 28.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 20.h),
          ProductSearchField(
            controller: _searchController,
            onChanged: (value) {
              ref
                  .read(productNotifierProvider.notifier)
                  .searchProducts(value.trim());
            },
          ),
          SizedBox(height: 18.h),
          Expanded(
            child: state.fetchProductsState.when(
              initial: () => LoadingState(),
              loading: () => LoadingState(),
              error: (failure) => ErrorState(
                title: 'Unable to load products',
                message: failure.message,
                onRetry: () =>
                    ref.read(productNotifierProvider.notifier).fetchProducts(),
              ),
              success: (products) {
                if (products.isEmpty) {
                  return const EmptyState(
                    icon: Icons.shopping_bag_outlined,
                    title: 'No products found',
                    description: '',
                  );
                }

                return LayoutBuilder(
                  builder: (context, constraints) {
                    final crossAxisCount = SizeUtil.getCrossAxisCount(
                      constraints.maxWidth,
                    );
                    final childAspectRatio = SizeUtil.getChildAspectRatio(
                      constraints.maxWidth,
                      crossAxisCount,
                    );

                    return GridView.builder(
                      padding: EdgeInsets.only(bottom: 8.h),
                      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                        crossAxisCount: crossAxisCount,
                        crossAxisSpacing: 16.w,
                        mainAxisSpacing: 16.h,
                        childAspectRatio: childAspectRatio,
                      ),
                      itemCount: products.length,
                      physics: const BouncingScrollPhysics(),
                      itemBuilder: (context, index) {
                        final product = products[index];
                        return ProductCard(
                          product: product,
                          onTap: () => context.pushNamed(
                            AppRouteName.productDetail,
                            extra: product,
                          ),
                        );
                      },
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
