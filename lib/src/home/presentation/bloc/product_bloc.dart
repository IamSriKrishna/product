import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/src/home/domain/usecase/product_usecase.dart';
import 'package:interview/src/home/presentation/bloc/product_event.dart';
import 'package:interview/src/home/presentation/bloc/product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductState> {
  final ProductUsecase _productUsecase;
  ProductBloc({required ProductUsecase productUsecase})
    : _productUsecase = productUsecase,
      super(ProductState.initial()) {
    on<ProductEvent>(getProduct);
  }

  Future<void> getProduct(
    ProductEvent event,
    Emitter<ProductState> emit,
  ) async {
    debugPrint("Bloc Loaded");
    try {
      final product = await _productUsecase.call();

      product.fold(
        (left) {
        emit(  state.copyWith(
            errMessage: left.message,
            status: ProductStatus.failure,
          ));
        },
        (right) {
          emit(
            state.copyWith(
              errMessage: "Success",
              status: ProductStatus.loaded,
              product: right,
            ),
          );
        },
      );
    } catch (e) {
      state.copyWith(errMessage: e.toString(), status: ProductStatus.failure);
    }
  }
}
