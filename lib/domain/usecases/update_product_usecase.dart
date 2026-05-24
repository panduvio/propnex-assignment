import 'package:propnex_assignment/domain/entities/product_entity.dart';
import 'package:propnex_assignment/domain/repositories/product_repository.dart';

class UpdateProductUsecase {
  final ProductRepository repository;

  UpdateProductUsecase(this.repository);

  Future<String> execute(ProductEntity product) async {
    final message = await repository.updateProduct(product);
    return message;
  }
}
