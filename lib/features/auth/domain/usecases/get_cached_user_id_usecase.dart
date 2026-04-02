// domain/usecases/get_cached_user_id_usecase.dart
import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/auth/domain/repositories/auth_repository.dart';

class GetCachedUserIdUsecase implements Usecase<String?, void> {
  final AuthRepository authRepository;

  GetCachedUserIdUsecase(this.authRepository);

  @override
  Future<Either<Failure, String?>> call({void params}) {
    return authRepository.getCachedUserId();
  }
}
