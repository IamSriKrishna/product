import 'package:interview/src/home/domain/entity/images.dart';

class ImageModel extends Images {
  const ImageModel({required super.images});

  factory ImageModel.fromJson(Map<String, dynamic> json) {
    return ImageModel(
      images: (json["images"] as List<dynamic>? ?? [])
          .map((e) => e.toString())
          .toList(),
    );
  }
}
