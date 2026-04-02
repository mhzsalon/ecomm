import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/utils/app_logger.dart';
import 'package:ecomm/features/cart/data/local_source/cart_local_data_source.dart';
import 'package:ecomm/features/cart/data/model/cart_model.dart';
import 'package:ecomm/features/cart/domain/entities/cart_entity.dart';
import 'package:ecomm/features/cart/domain/repositories/cart_repository.dart';

class CartRepositoryImpl implements CartRepository {
  final CartLocalDataSource localDataSource;

  CartRepositoryImpl({required this.localDataSource});

  @override
  Future<Either<Failure, List<CartEntity>>> fetchCartItem(String userId) async {
    try {
      final items = await localDataSource.fetchCartItems(userId);
      return Right(items.map((e) => e.toEntity()).toList());
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> addToCart(CartEntity item) async {
    try {
      await localDataSource.addToCart(CartModel.fromEntity(item));
      return Right(null);
    } on CacheException catch (e, st) {
      AppLogger.error("Add Cart Error", e.message, st);
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> deleteItem(String id) async {
    try {
      await localDataSource.deleteItem(id);
      return Right(null);
    } on CacheException catch (e, st) {
      AppLogger.error("Delete Item Error", e.message, st);
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> updateCartItem(CartEntity item) async {
    try {
      await localDataSource.updateCartItem(CartModel.fromEntity(item));
      return Right(null);
    } on CacheException catch (e, st) {
      AppLogger.error("Update Cart Error", e.message, st);
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> clearCart() async {
    try {
      await localDataSource.clearCart();
      return Right(null);
    } on CacheException catch (e, st) {
      AppLogger.error("Clear Cart Error", e.message, st);
      return Left(CacheFailure(e.message));
    }
  }
}
