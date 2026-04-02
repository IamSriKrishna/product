import 'package:dartz/dartz.dart';
import 'package:equatable/equatable.dart';
import 'package:interview/core/network/failure.dart';

abstract class Usecase<T, Params> {
  Future<Either<Failure, T>> call();
}

class NoParams extends Equatable {
  @override
  List<Object?> get props => [];
}
