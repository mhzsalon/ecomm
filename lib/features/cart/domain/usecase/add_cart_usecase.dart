import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:ecomm/features/cart/domain/repositories/cart_repository.dart';
import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:equatable/equatable.dart';
import 'package:uuid/uuid.dart';

class AddCartUsecase implements Usecase<void, CartParams> {
  final CartRepository cartRepository;

  AddCartUsecase(this.cartRepository);

  @override
  Future<Either<Failure, void>> call({required CartParams params}) {
    final cartItem = CartEntity(
      id: const Uuid().v4(),
      userId: params.userId,
      product: params.product,
      quantity: params.quantity,
      totalPrice: params.product.price * params.quantity,
      createdAt: DateTime.now(),
    );
    return cartRepository.addToCart(cartItem);
  }
}

class CartParams extends Equatable {
  final String userId;
  final ProductEntity product;
  final int quantity;

  const CartParams({
    required this.userId,
    required this.product,
    required this.quantity,
  });

  @override
  List<Object?> get props => [userId, product, quantity];
}
