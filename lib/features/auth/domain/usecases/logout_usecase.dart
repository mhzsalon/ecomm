import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/auth/domain/repositories/auth_repository.dart';

class LogoutUsecase implements Usecase<void, void> {
  final AuthRepository authRepository;

  LogoutUsecase(this.authRepository);
  @override
  Future<Either<Failure, void>> call({void params}) {
    return authRepository.logoutUser();
  }
}
