import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/cart/domain/repositories/cart_repository.dart';

class ClearCartUsecase implements Usecase<void, void> {
  final CartRepository cartRepository;

  ClearCartUsecase(this.cartRepository);
  @override
  Future<Either<Failure, void>> call({void params}) {
    return cartRepository.clearCart();
  }
}
