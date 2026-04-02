import 'package:dartz/dartz.dart';
import 'package:ecomm/core/error/failures.dart';

abstract class Usecase<T, Params> {
  Future<Either<Failure, T>> call({required Params params});
}

abstract class StreamUsecase<T, Params> {
  Stream<Either<Failure, T>> call({required Params params});
}
