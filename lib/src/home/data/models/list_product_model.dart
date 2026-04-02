import 'package:interview/src/home/data/models/product_model.dart';
import 'package:interview/src/home/domain/entity/list_product.dart';

class ListProductModel extends ListProduct {
  ListProductModel({required super.product});

  factory ListProductModel.fromJson(List<dynamic> json) {
    return ListProductModel(
      product: (json as List<dynamic>? ?? [])
          .map((e) => ProductModel.fromJson(e))
          .toList(),
    );
  }
}
