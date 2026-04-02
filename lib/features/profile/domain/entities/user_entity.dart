import 'package:equatable/equatable.dart';

class UserEntity extends Equatable {
  final String userId;
  final String fullName;
  final String email;
  final DateTime createdAt;

  const UserEntity({
    required this.userId,
    required this.fullName,
    required this.email,
    required this.createdAt,
  });
  UserEntity copyWith({
    String? userId,
    String? fullName,
    String? email,
    DateTime? createdAt,
  }) {
    return UserEntity(
      userId: userId ?? this.userId,
      fullName: fullName ?? this.fullName,
      email: email ?? this.email,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  @override
  List<Object?> get props => [userId, fullName, email];
}
