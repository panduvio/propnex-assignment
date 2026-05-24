import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:propnex_assignment/dependency_injection.dart';
import 'package:propnex_assignment/domain/entities/product_entity.dart';
import 'package:propnex_assignment/domain/usecases/add_product_usecase.dart';
import 'package:propnex_assignment/domain/usecases/delete_product_usecase.dart';
import 'package:propnex_assignment/domain/usecases/get_all_products_usecase.dart';
import 'package:propnex_assignment/domain/usecases/update_product_usecase.dart';

enum ProductState {
  initial,
  loading,
  getSuccess,
  addSuccess,
  updateSuccess,
  deleteSuccess,
  error,
}

class ProductProvider extends ChangeNotifier {
  List<ProductEntity> _products = [];
  List<ProductEntity> _filteredProducts = [];
  List<String> _categories = [];
  int _shownProducts = 0;
  bool _isShownAll = false;
  ProductState _state = ProductState.initial;
  String _stateMessage = '';
  String _selectedCategory = '';

  List<ProductEntity> get products => _products;
  List<ProductEntity> get filteredProducts => _filteredProducts;
  List<String> get categories => _categories;
  int get shownProducts => _shownProducts;
  bool get isShownAll => _isShownAll;
  ProductState get state => _state;
  String? get stateMessage => _stateMessage;
  String get selectedCategory => _selectedCategory;

  void showProductsByCategory(String category) {
    _filteredProducts = products.where((e) => e.category == category).toList();
    _shownProducts = _filteredProducts.length > 10
        ? _filteredProducts.length ~/ 4
        : _filteredProducts.length;
    notifyListeners();
  }

  void showAllProducts() {
    _shownProducts = filteredProducts.length;
    _isShownAll = true;
    notifyListeners();
  }

  void showLessProducts() {
    _shownProducts = _filteredProducts.length > 10
        ? _filteredProducts.length ~/ 4
        : _filteredProducts.length;
    _isShownAll = false;
    notifyListeners();
  }

  void filterProducts(String query) {
    final search = query.toLowerCase();

    if (search.isEmpty) {
      _filteredProducts = _products;
    } else {
      _filteredProducts = _products.where((product) {
        final title = product.title.toLowerCase();
        final category = product.category.toLowerCase();

        return title.contains(search) || category.contains(search);
      }).toList();
    }

    _shownProducts = _isShownAll
        ? _filteredProducts.length
        : (_filteredProducts.length > 10
                  ? _filteredProducts.length ~/ 4
                  : _filteredProducts.length)
              .clamp(0, _filteredProducts.length);

    notifyListeners();
  }

  Future<void> getAllProducts() async {
    try {
      _state = ProductState.loading;
      notifyListeners();

      _products = await sl<GetAllProductsUsecase>().execute();
      _filteredProducts = _products;
      _shownProducts = _filteredProducts.length > 10
          ? _filteredProducts.length ~/ 4
          : _filteredProducts.length;
      _categories = _filteredProducts.map((e) => e.category).toSet().toList();

      _state = ProductState.getSuccess;
      notifyListeners();
    } catch (e) {
      _stateMessage = e.toString();
      log('Error: $e');

      _state = ProductState.error;
      notifyListeners();
    }
  }

  Future<void> addProduct(ProductEntity product) async {
    try {
      _state = ProductState.loading;
      notifyListeners();

      final message = await sl<AddProductUsecase>().execute(product);
      _stateMessage = message;
      _state = ProductState.addSuccess;
      notifyListeners();
    } catch (e) {
      _stateMessage = e.toString();

      _state = ProductState.error;
      notifyListeners();
    }
  }

  Future<void> updateProduct(ProductEntity product) async {
    try {
      _state = ProductState.loading;
      notifyListeners();

      final message = await sl<UpdateProductUsecase>().execute(product);
      _stateMessage = message;
      _state = ProductState.updateSuccess;
      notifyListeners();
    } catch (e) {
      _stateMessage = e.toString();

      _state = ProductState.error;
      notifyListeners();
    }
  }

  Future<void> deleteProduct(int id) async {
    try {
      _state = ProductState.loading;
      notifyListeners();

      final message = await sl<DeleteProductUsecase>().execute(id);
      _state = ProductState.deleteSuccess;
      _stateMessage = message;
      notifyListeners();
    } catch (e) {
      _stateMessage = e.toString();

      _state = ProductState.error;
      notifyListeners();
    }
  }
}
