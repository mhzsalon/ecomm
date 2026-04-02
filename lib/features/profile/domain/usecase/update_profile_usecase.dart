import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:ecomm/features/profile/domain/repositories/profile_repository.dart';

class UpdateProfileUsecase implements Usecase<void, UserEntity> {
  final ProfileRepository profileRepository;

  UpdateProfileUsecase(this.profileRepository);
  @override
  Future<Either<Failure, void>> call({required UserEntity params}) {
    return profileRepository.updateProfile(params);
  }
}
