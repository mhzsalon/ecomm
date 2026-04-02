import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';

import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/auth/domain/repositories/auth_repository.dart';

class RegisterUsecase implements Usecase<String, RegisterParams> {
  final AuthRepository authRepository;

  RegisterUsecase(this.authRepository);
  @override
  Future<Either<Failure, String>> call({required RegisterParams params}) async {
    if (params.password != params.confirmPassword) {
      return Left(AuthFailure("Passwords do not match"));
    }
    return authRepository.registerUser(params);
  }
}

class RegisterParams extends Equatable {
  final String email;
  final String fullName;
  final String password;
  final String confirmPassword;
  const RegisterParams({
    required this.email,
    required this.fullName,
    required this.password,
    required this.confirmPassword,
  });

  @override
  List<Object> get props => [email, fullName, password, confirmPassword];
}
