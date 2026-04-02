import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:ecomm/features/cart/domain/repositories/cart_repository.dart';

class UpdateCartItemUsecase implements Usecase<void, CartEntity> {
  final CartRepository cartRepository;

  UpdateCartItemUsecase(this.cartRepository);

  @override
  Future<Either<Failure, void>> call({required CartEntity params}) {
    return cartRepository.updateCartItem(params);
  }
}
