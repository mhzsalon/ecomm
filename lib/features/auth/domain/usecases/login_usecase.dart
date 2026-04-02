import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/auth/domain/repositories/auth_repository.dart';
import 'package:equatable/equatable.dart';

class LoginUsecase implements Usecase<String, LoginParams> {
  final AuthRepository authRepository;

  LoginUsecase(this.authRepository);
  @override
  Future<Either<Failure, String>> call({required LoginParams params}) async {
    return authRepository.loginUser(params);
  }
}

class LoginParams extends Equatable {
  final String email;
  final String password;

  const LoginParams({required this.email, required this.password});

  @override
  List<Object?> get props => [email, password];
}
