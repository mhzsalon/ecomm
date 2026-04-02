import 'package:equatable/equatable.dart';

abstract class Failure extends Equatable {
  String get message;
  @override
  List<Object?> get props => [message];
}

class CacheFailure extends Failure {
  final String errorMessage;
  CacheFailure([this.errorMessage = "Cache error occurred"]);
  @override
  String get message => errorMessage;
}

class NetworkFailure extends Failure {
  final String errorMessage;
  NetworkFailure([this.errorMessage = "No internet connection"]);
  @override
  String get message => errorMessage;
}

class ServerFailure extends Failure {
  final String errorMessage;
  ServerFailure([this.errorMessage = "Server error"]);
  @override
  String get message => errorMessage;
}

class AuthFailure extends Failure {
  final String errorMessage;
  AuthFailure(this.errorMessage);
  @override
  String get message => errorMessage;
}
