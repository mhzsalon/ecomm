import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
part 'cart_state.freezed.dart';

@freezed
abstract class CartState with _$CartState {
  factory CartState({
    @Default(FetchCartListState.initial())
    final FetchCartListState fetchCartState,

    @Default(AddToCartState.initial()) final AddToCartState addToCartState,
  }) = _CartState;
}

// fetch — needs loading since it's an async read
@freezed
class FetchCartListState with _$FetchCartListState {
  const factory FetchCartListState.initial() = _FetchCartListStateInitial;
  const factory FetchCartListState.loading() = _FetchCartListStateLoading;
  const factory FetchCartListState.success(List<CartEntity> items) =
      _FetchCartListStateSuccess;
  const factory FetchCartListState.error(Failure failure) =
      _FetchCartListStateError;
}

// add — needs loading since it's an async write
@freezed
class AddToCartState with _$AddToCartState {
  const factory AddToCartState.initial() = _AddToCartStateInitial;
  const factory AddToCartState.loading() = _AddToCartStateLoading;
  const factory AddToCartState.success() = _AddToCartStateSuccess;
  const factory AddToCartState.error(Failure failure) = _AddToCartStateError;
}
