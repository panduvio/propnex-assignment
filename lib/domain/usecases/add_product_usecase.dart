import 'package:propnex_assignment/domain/entities/product_entity.dart';
import 'package:propnex_assignment/domain/repositories/product_repository.dart';

class AddProductUsecase {
  final ProductRepository repository;

  AddProductUsecase(this.repository);

  Future<String> execute(ProductEntity product) async {
    final message = await repository.addProduct(product);
    return message;
  }
}
