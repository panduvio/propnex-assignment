import 'package:propnex_assignment/domain/entities/product_entity.dart';

abstract class ProductRepository {
  Future<List<ProductEntity>> getAllProducts();
  Future<String> addProduct(ProductEntity product);
  Future<String> updateProduct(ProductEntity product);
  Future<String> deleteProduct(int id);
}
