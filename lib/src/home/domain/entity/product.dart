import 'package:interview/src/home/domain/entity/category.dart';
import 'package:interview/src/home/domain/entity/images.dart';

class Product {
  final int id;
  final String title;
  final String slug;
  final int price;
  final String description;
  final Category category;
  final Images images;
  final String createdAt;
  final String updatedAt;

  Product({
    required this.id,
    required this.title,
    required this.slug,
    required this.description,
    required this.price,
    required this.category,
    required this.images,
    required this.createdAt,
    required this.updatedAt,
  });
}
