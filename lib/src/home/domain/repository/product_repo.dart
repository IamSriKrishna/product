import 'package:dartz/dartz.dart';
import 'package:interview/core/network/failure.dart';
import 'package:interview/src/home/domain/entity/list_product.dart';

abstract class ProductRepo {
  Future<Either<Failure, ListProduct>> getProduct();
}
