import 'package:equatable/equatable.dart';
import 'package:interview/src/home/domain/entity/list_product.dart';

enum ProductStatus { initial, loading, loaded, failure }

class ProductState extends Equatable {
  final String errMessage;
  final ProductStatus status;
  final ListProduct product;

  const ProductState({
    required this.errMessage,
    required this.product,
    required this.status,
  });

  factory ProductState.initial() {
    return ProductState(
      errMessage: "",
      product: ListProduct.initial(),
      status: ProductStatus.initial,
    );
  }

  ProductState copyWith({
    String? errMessage,
    ProductStatus? status,
    ListProduct? product,
  }) {
    return ProductState(
      errMessage: errMessage ?? this.errMessage,
      product: product ?? this.product,
      status: status ?? this.status,
    );
  }

  @override
  List<Object?> get props => [errMessage, product, status];
}
