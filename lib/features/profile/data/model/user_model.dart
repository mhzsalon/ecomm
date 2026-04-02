import 'package:ecomm/features/profile/domain/entities/user_entity.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'user_model.freezed.dart';
part 'user_model.g.dart';

@freezed
abstract class UserModel with _$UserModel {
  const UserModel._(); // private constructor

  const factory UserModel({
    required String userId,
    required String fullName,
    required String email,
    required DateTime createdAt,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  factory UserModel.fromEntity(UserEntity entity) => UserModel(
    userId: entity.userId,
    fullName: entity.fullName,
    email: entity.email,
    createdAt: entity.createdAt,
  );

  UserEntity toEntity() => UserEntity(
    userId: userId,
    fullName: fullName,
    email: email,
    createdAt: createdAt,
  );
}
