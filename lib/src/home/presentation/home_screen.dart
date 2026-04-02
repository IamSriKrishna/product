import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:interview/core/service/service_locator.dart';
import 'package:interview/src/home/presentation/bloc/product_bloc.dart';
import 'package:interview/src/home/presentation/bloc/product_event.dart';
import 'package:interview/src/home/presentation/bloc/product_state.dart';
import 'package:interview/src/home/presentation/widgets/home_appbar.dart';
import 'package:interview/src/home/presentation/widgets/home_widgets.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => sl<ProductBloc>()..add(GetProduct()),
      child: BlocBuilder<ProductBloc, ProductState>(
        builder: (context, state) {
          debugPrint(state.status.toString());
          if (state.status == ProductStatus.loaded) {
            return Scaffold(
              backgroundColor: Colors.white,
              body: CustomScrollView(
                slivers: [
                  HomeAppbar(),
                  SliverList.builder(
                    itemBuilder: (context, index) {
                      final product = state.product.product[index];
                      return Padding(
                        padding: const EdgeInsets.all(8.0),
                        child: Container(
                          alignment: Alignment.center,
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: Colors.black.withOpacity(0.5),
                            ),
                            borderRadius: BorderRadius.circular(10),
                          ),
                          height: MediaQuery.of(context).size.height * 0.5,
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.center,
                            children: [
                              Expanded(
                                flex: 2,
                                child: product.images.images.isNotEmpty
                                    ? Image.network(
                                        product.images.images[0],
                                        width: double.infinity,
                                        fit: BoxFit.fill,
                                        errorBuilder:
                                            (context, error, stackTrace) =>
                                                const Icon(
                                                  Icons.broken_image,
                                                  size: 48,
                                                ),
                                      )
                                    : const Icon(
                                        Icons.image_not_supported,
                                        size: 48,
                                      ),
                              ),
                              Expanded(
                                flex: 2,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Padding(
                                      padding: const EdgeInsets.symmetric(
                                        vertical: 8.0,
                                      ),
                                      child: Text(
                                        product.title,
                                        style: TextStyle(fontSize: 20),
                                      ),
                                    ),
                                    Text(
                                      product.slug,
                                      style: TextStyle(
                                        fontSize: 16,
                                        color: Colors.grey,
                                      ),
                                    ),
                                    Text(
                                      "\$${product.price}/-",
                                      style: TextStyle(
                                        fontSize: 18,
                                        color: Colors.black,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    HomeWidgets.rating(),
                                    Padding(
                                      padding: const EdgeInsets.all(8.0),
                                      child: Text(
                                        product.description,
                                        maxLines: 4,
                                        overflow: TextOverflow.ellipsis,
                                        style: TextStyle(fontSize: 12),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                    itemCount: state.product.product.length,
                  ),
                ],
              ),
            );
          }

          return Scaffold(body: Center(child: CircularProgressIndicator()));
        },
      ),
    );
  }
}
