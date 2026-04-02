import 'package:interview/src/home/data/models/category_model.dart';
import 'package:interview/src/home/data/models/image_model.dart';
import 'package:interview/src/home/domain/entity/product.dart';

class ProductModel extends Product {
  ProductModel({
    required super.id,
    required super.title,
    required super.slug,
    required super.price,
    required super.description,
    required super.category,
    required super.images,
    required super.createdAt,
    required super.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id'] as int? ?? 0,
      title: json['title'] as String? ?? "",
      slug: json['slug'] as String? ?? "",
      price: json['price'] as int? ?? 0,
      description: json['description'] as String? ?? "",
      category: CategoryModel.fromJson(json),
      images: ImageModel.fromJson(json),
      createdAt: json['created_at'] as String? ?? "",
      updatedAt: json['updated_at'] as String? ?? "",
    );
  }
}
