import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';
import 'package:ecomm/core/usecases/usecase.dart';
import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:ecomm/features/profile/domain/repositories/profile_repository.dart';

class FetchUserProfileUsecase implements Usecase<UserEntity, String> {
  final ProfileRepository profileRepository;

  FetchUserProfileUsecase(this.profileRepository);
  @override
  Future<Either<Failure, UserEntity>> call({required String params}) async {
    return profileRepository.fetchUserProfile(params);
  }
}
