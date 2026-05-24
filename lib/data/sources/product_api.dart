import 'dart:convert';
import 'dart:developer';

import 'package:propnex_assignment/data/models/product_model.dart';
import 'package:http/http.dart' as http;

class ProductApi {
  final baseUrl = 'https://dummyjson.com/products';

  Future<List<ProductModel>> getAllProducts() async {
    try {
      final url = Uri.parse(baseUrl);
      final response = await http.get(url);
      if (response.statusCode == 200) {
        final data = jsonDecode(response.body);

        final List products = data['products'];

        return products.map((e) => ProductModel.fromJson(e)).toList();
      } else {
        throw Exception('Failed to load products');
      }
    } catch (e) {
      throw Exception('Failed to load products: $e');
    }
  }

  Future<String> addProduct(ProductModel product) async {
    try {
      final url = await Uri.parse('$baseUrl/add');
      final response = await http.post(
        url,
        body: jsonEncode(product.toCreateJson()),
      );
      if (response.statusCode == 200 || response.statusCode == 201) {
        return 'Success to Add';
      } else {
        log('Status code:: ${response.statusCode}');
        return 'Failed to Add';
      }
    } catch (e) {
      log('Failed to Add: $e');
      return 'Something is wrong';
    }
  }

  Future<String> updateProduct(ProductModel product) async {
    try {
      final url = await Uri.parse('$baseUrl/${product.id}');
      final response = await http.patch(
        url,
        headers: {'Content-Type': 'application/json'},
        body: jsonEncode(product.toCreateJson()),
      );
      if (response.statusCode == 200) {
        return 'Success to Update';
      } else {
        return 'Failed to Update';
      }
    } catch (e) {
      log('Failed to Update: $e');
      return 'Something is wrong';
    }
  }

  Future<String> deleteProduct(int id) async {
    try {
      final url = Uri.parse('$baseUrl/$id');
      final response = await http.delete(url);
      if (response.statusCode == 200) {
        return 'Success to Delete';
      } else {
        return 'Failed to Delete';
      }
    } catch (e) {
      log('Failed to Delete: $e');
      return 'Something is wrong';
    }
  }
}
