import 'package:get_it/get_it.dart';
import 'package:propnex_assignment/data/repositories/product_repository_impl.dart';
import 'package:propnex_assignment/data/sources/product_api.dart';
import 'package:propnex_assignment/domain/repositories/product_repository.dart';
import 'package:propnex_assignment/domain/usecases/add_product_usecase.dart';
import 'package:propnex_assignment/domain/usecases/delete_product_usecase.dart';
import 'package:propnex_assignment/domain/usecases/get_all_products_usecase.dart';
import 'package:propnex_assignment/domain/usecases/update_product_usecase.dart';

final sl = GetIt.instance;

void setUp() {
  // API
  sl.registerLazySingleton<ProductApi>(() => ProductApi());
  // Repositories
  sl.registerLazySingleton<ProductRepository>(
    () => ProductRepositoryImpl(sl()),
  );

  // Usecases
  sl.registerLazySingleton<GetAllProductsUsecase>(
    () => GetAllProductsUsecase(sl()),
  );
  sl.registerLazySingleton<AddProductUsecase>(() => AddProductUsecase(sl()));
  sl.registerLazySingleton<UpdateProductUsecase>(
    () => UpdateProductUsecase(sl()),
  );
  sl.registerLazySingleton<DeleteProductUsecase>(
    () => DeleteProductUsecase(sl()),
  );
}
