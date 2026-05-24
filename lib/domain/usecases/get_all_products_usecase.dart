import 'package:propnex_assignment/domain/entities/product_entity.dart';
import 'package:propnex_assignment/domain/repositories/product_repository.dart';

class GetAllProductsUsecase {
  final ProductRepository repository;

  GetAllProductsUsecase(this.repository);

  Future<List<ProductEntity>> execute() async {
    final products = await repository.getAllProducts();
    return products;
  }
}
