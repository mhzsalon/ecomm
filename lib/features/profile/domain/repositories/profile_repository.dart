import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';

abstract class ProfileRepository {
  Future<Either<Failure, UserEntity>> fetchUserProfile(String userId);
  Future<Either<Failure, void>> updateProfile(UserEntity params);
}
