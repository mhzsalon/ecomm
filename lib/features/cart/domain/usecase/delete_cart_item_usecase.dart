import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/cart/domain/repositories/cart_repository.dart';

class DeleteCartItemUsecase implements Usecase<void, String> {
  final CartRepository cartRepository;

  DeleteCartItemUsecase(this.cartRepository);
  @override
  Future<Either<Failure, void>> call({required String params}) {
    return cartRepository.deleteItem(params);
  }
}
