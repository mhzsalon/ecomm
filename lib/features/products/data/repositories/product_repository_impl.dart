import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/utils/app_logger.dart';
import 'package:ecomm/features/products/data/remote_source/product_remote_data_source.dart';
import 'package:ecomm/features/products/domain/entities/product_entity.dart';
import 'package:ecomm/features/products/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductRemoteDataSource remoteDataSource;

  ProductRepositoryImpl(this.remoteDataSource);
  @override
  Future<Either<Failure, List<ProductEntity>>> fetchProduct() async {
    try {
      final productList = await remoteDataSource.fetchProducts();
      return Right(productList.map((e) => e.toEntity()).toList());
    } on ServerException catch (e, st) {
      AppLogger.error("Clear Cart Error", e.message, st);
      return Left(ServerFailure(e.message));
    }
  }
}
