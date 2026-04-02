import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:ecomm/features/products/domain/repositories/product_repository.dart';

class FetchProductUsecase implements Usecase<List<ProductEntity>, void> {
  final ProductRepository productRepository;

  FetchProductUsecase(this.productRepository);
  @override
  Future<Either<Failure, List<ProductEntity>>> call({void params}) {
    return productRepository.fetchProduct();
  }
}
