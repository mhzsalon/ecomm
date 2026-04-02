import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/auth/data/source/local_source.dart/auth_local_data_source.dart';
import 'package:ecomm/features/auth/data/source/remote_source/auth_remote_data_source.dart';
import 'package:ecomm/features/auth/domain/repositories/auth_repository.dart';
import 'package:ecomm/features/auth/domain/usecases/login_usecase.dart';
import 'package:ecomm/features/auth/domain/usecases/register_usecase.dart';

class AuthRepositoryImpl implements AuthRepository {
  final AuthRemoteDataSource remoteDataSource;
  final AuthLocalDataSource localDataSource;

  AuthRepositoryImpl({
    required this.remoteDataSource,
    required this.localDataSource,
  });

  @override
  Future<Either<Failure, String>> loginUser(LoginParams params) async {
    try {
      final userId = await remoteDataSource.loginUser(params);

      //caching logged in user's id
      await localDataSource.cacheUserId(userId);

      return Right(userId);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String>> registerUser(RegisterParams params) async {
    try {
      final userId = await remoteDataSource.registerUser(params);

      //caching registered user's id
      await localDataSource.cacheUserId(userId);

      return Right(userId);
    } on AuthException catch (e) {
      return Left(AuthFailure(e.message));
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> logoutUser() async {
    try {
      await remoteDataSource.logoutUser();
      await localDataSource.deleteCachedUserId();
      return Right(null);
    } on ServerException catch (e) {
      return Left(ServerFailure(e.message));
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, String?>> getCachedUserId() async {
    try {
      final userId = await localDataSource.getCachedUserId();
      return Right(userId);
    } on CacheException catch (e) {
      return Left(CacheFailure(e.message));
    }
  }
}
