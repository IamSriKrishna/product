import 'package:dartz/dartz.dart';
import 'package:interview/core/constant/usecase.dart';
import 'package:interview/core/network/failure.dart';
import 'package:interview/src/home/domain/entity/list_product.dart';
import 'package:interview/src/home/domain/repository/product_repo.dart';

class ProductUsecase extends Usecase<ListProduct, NoParams> {
  final ProductRepo repository;

  ProductUsecase({required this.repository});

  @override
  Future<Either<Failure, ListProduct>> call() async {
    return await repository.getProduct();
  }
}
