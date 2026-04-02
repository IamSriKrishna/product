import 'package:dartz/dartz.dart';
import 'package:interview/core/network/failure.dart';
import 'package:interview/src/home/data/datasource/product_remote_date_source.dart';
import 'package:interview/src/home/domain/entity/list_product.dart';
import 'package:interview/src/home/domain/repository/product_repo.dart';

class ProductRepoImpl implements ProductRepo {
  final HomeRemoteDateSourceImpl homeRemoteDateSourceImpl;

  const ProductRepoImpl({required this.homeRemoteDateSourceImpl});

  @override
  Future<Either<Failure, ListProduct>> getProduct() async {
    try {
      final repo = await homeRemoteDateSourceImpl.getProduct();
      Right(repo);

      return right(repo);
    } catch (e) {
      Left(e);
      throw Exception(e);
    }
  }
}
