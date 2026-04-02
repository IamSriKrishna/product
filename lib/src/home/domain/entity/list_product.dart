import 'package:interview/src/home/domain/entity/product.dart';

class ListProduct {
  final List<Product> product;

  const ListProduct({required this.product});

  factory ListProduct.initial() {
    return ListProduct(product: []);
  }
}
