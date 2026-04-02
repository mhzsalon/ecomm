import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';

abstract class CartRepository {
  Future<Either<Failure, List<CartEntity>>> fetchCartItem(String userId);
  Future<Either<Failure, void>> addToCart(CartEntity item);
  Future<Either<Failure, void>> deleteItem(String id);
  Future<Either<Failure, void>> updateCartItem(CartEntity item);
  Future<Either<Failure, void>> clearCart();
}
