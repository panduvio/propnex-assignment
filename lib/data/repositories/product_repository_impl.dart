import 'package:propnex_assignment/data/models/product_model.dart';
import 'package:propnex_assignment/data/sources/product_api.dart';
import 'package:propnex_assignment/domain/entities/product_entity.dart';
import 'package:propnex_assignment/domain/repositories/product_repository.dart';

class ProductRepositoryImpl implements ProductRepository {
  final ProductApi _api;

  ProductRepositoryImpl(this._api);

  @override
  Future<String> addProduct(ProductEntity product) async {
    final productModel = ProductModel.fromEntity(product);
    final message = await _api.addProduct(productModel);
    return message;
  }

  @override
  Future<String> deleteProduct(int id) async {
    final message = await _api.deleteProduct(id);
    return message;
  }

  @override
  Future<List<ProductEntity>> getAllProducts() async {
    final products = await _api.getAllProducts();
    return products.map((e) => e.toEntity()).toList();
  }

  @override
  Future<String> updateProduct(ProductEntity product) async {
    final productModel = ProductModel.fromEntity(product);
    final message = await _api.updateProduct(productModel);
    return message;
  }
}
