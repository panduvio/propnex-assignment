import 'package:propnex_assignment/domain/entities/product_entity.dart';

class FilterHelper {
  static List<ProductEntity> filterByQuery({
    required List<ProductEntity> products,
    required String query,
  }) {
    final search = query.toLowerCase();

    return products.where((product) {
      final title = product.title.toLowerCase();
      final category = product.category.toLowerCase();
      return title.contains(search) || category.contains(search);
    }).toList();
  }
}
