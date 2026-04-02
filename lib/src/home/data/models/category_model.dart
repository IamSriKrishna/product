import 'package:interview/src/home/domain/entity/category.dart';

class CategoryModel extends Category {
  CategoryModel({
    required super.id,
    required super.name,
    required super.slug,
    required super.image,
    required super.createdAt,
    required super.updatedAt,
  });

  factory CategoryModel.fromJson(Map<String, dynamic> json) {
    return CategoryModel(
      id: json['id'] as int? ?? 0,
      name: json['name'] as String? ?? "",
      slug: json['slug'] as String? ?? "",
      image: json['image'] as String? ?? "",
      createdAt: json['creationAt'] as String? ?? "",
      updatedAt: json['updatedAt'] as String? ?? "",
    );
  }
}
