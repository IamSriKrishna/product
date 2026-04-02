import 'package:get_it/get_it.dart';
import 'package:interview/core/network/dioclient.dart';
import 'package:interview/src/home/data/datasource/product_remote_date_source.dart';
import 'package:interview/src/home/data/repository/product_repo.dart';
import 'package:interview/src/home/domain/repository/product_repo.dart';
import 'package:interview/src/home/domain/usecase/product_usecase.dart';
import 'package:interview/src/home/presentation/bloc/product_bloc.dart';

GetIt sl = GetIt.instance;

void serviceLocator() {
  sl.registerLazySingleton(() => Dioclient());

  sl.registerLazySingleton<HomeRemoteDateSourceImpl>(
    () => HomeRemoteDateSourceImpl(dioclient: sl()),
  );

  sl.registerLazySingleton<ProductRepo>(
    () => ProductRepoImpl(homeRemoteDateSourceImpl: sl()),
  );

  sl.registerLazySingleton<ProductUsecase>(
    () => ProductUsecase(repository: sl()),
  );

  sl.registerFactory<ProductBloc>(
    () => ProductBloc(productUsecase: sl()),
  );
}