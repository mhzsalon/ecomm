import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_state.freezed.dart';

@freezed
abstract class ProductState with _$ProductState {
  factory ProductState({
    @Default(FetchProductsState.initial())
    final FetchProductsState fetchProductsState,
    @Default([])
    final List<ProductEntity> allProducts, // cache for search restore
  }) = _ProductState;
}

@freezed
class FetchProductsState with _$FetchProductsState {
  const factory FetchProductsState.initial() = _FetchProductsStateInitial;
  const factory FetchProductsState.loading() = _FetchProductsStateLoading;
  const factory FetchProductsState.success(List<ProductEntity> products) =
      _FetchProductsStateSuccess;
  const factory FetchProductsState.error(Failure failure) =
      _FetchProductsStateError;
}
