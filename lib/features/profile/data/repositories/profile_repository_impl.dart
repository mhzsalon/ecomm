import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/exceptions.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/utils/app_logger.dart';
import 'package:ecomm/features/profile/data/model/user_model.dart';
import 'package:ecomm/features/profile/data/remote_source/profile_remote_data_source.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:ecomm/features/profile/domain/repositories/profile_repository.dart';

class ProfileRepositoryImpl implements ProfileRepository {
  final ProfileRemoteDataSource remoteDataSource;

  ProfileRepositoryImpl(this.remoteDataSource);
  @override
  Future<Either<Failure, UserEntity>> fetchUserProfile(String userId) async {
    try {
      final userData = await remoteDataSource.fetchProfile(userId);
      return Right(userData.toEntity());
    } on ServerException catch (e, st) {
      AppLogger.error("Fetch Profile Error", e.message, st);
      return Left(ServerFailure(e.message));
    }
  }

  @override
  Future<Either<Failure, void>> updateProfile(UserEntity params) async {
    try {
      final user = UserModel.fromEntity(params);
      await remoteDataSource.updateProfile(user);
      return Right(null);
    } on ServerException catch (e, st) {
      AppLogger.error("Update Profile Error", e.message, st);
      return Left(ServerFailure(e.message));
    }
  }
}
