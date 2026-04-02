import 'package:flutter/rendering.dart';
import 'package:interview/core/app/app_url.dart';
import 'package:interview/core/network/dioclient.dart';
import 'package:interview/src/home/data/models/list_product_model.dart';

abstract class HomeRemoteDateSource {
  Future<ListProductModel> getProduct();
}

class HomeRemoteDateSourceImpl implements HomeRemoteDateSource {
  final Dioclient dioclient;

  HomeRemoteDateSourceImpl({required this.dioclient});

  @override
  Future<ListProductModel> getProduct() async {
    try {
      final res = await dioclient.get(AppUrl.getProduct);
      debugPrint("data:${res.data}");
      return ListProductModel.fromJson(res.data as List<dynamic>);
     
    } catch (e) {
      debugPrint("data:${e.toString()}");
      rethrow;
    }
  }
}
