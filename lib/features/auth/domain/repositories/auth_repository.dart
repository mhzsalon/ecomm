import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/features/auth/domain/usecases/login_usecase.dart';
import 'package:ecomm/features/auth/domain/usecases/register_usecase.dart';

abstract class AuthRepository {
  Future<Either<Failure, String>> loginUser(LoginParams params);
  Future<Either<Failure, String>> registerUser(RegisterParams params);
  Future<Either<Failure, void>> logoutUser();
  Future<Either<Failure, String?>> getCachedUserId();
}
