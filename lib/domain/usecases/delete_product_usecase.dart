import 'package:propnex_assignment/domain/repositories/product_repository.dart';

class DeleteProductUsecase {
  final ProductRepository repository;

  DeleteProductUsecase(this.repository);

  Future<String> execute(int id) async {
    final message = await repository.deleteProduct(id);
    return message;
  }
}
