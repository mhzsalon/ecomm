import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:ecomm/features/cart/domain/repositories/cart_repository.dart';

class FetchCartItemUsecase implements Usecase<List<CartEntity>, String> {
  final CartRepository cartRepository;

  FetchCartItemUsecase(this.cartRepository);
  @override
  Future<Either<Failure, List<CartEntity>>> call({
    required String params,
  }) async {
    return cartRepository.fetchCartItem(params);
  }
}
