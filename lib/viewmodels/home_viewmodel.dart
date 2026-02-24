import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';
import '../repositories/product_repository.dart';
import '../repositories/category_repository.dart';

class HomeViewModel with ChangeNotifier {
  final ProductRepository _productRepository;
  final CategoryRepository _categoryRepository;

  HomeViewModel(this._productRepository, this._categoryRepository);

  List<Category> _categories = [];
  List<Product> _featuredProducts = [];
  bool _isLoading = false;

  List<Category> get categories => _categories;
  List<Product> get featuredProducts => _featuredProducts;
  bool get isLoading => _isLoading;

  Future<void> initHome() async {
    _isLoading = true;
    notifyListeners();

    try {
      _categories = await _categoryRepository.fetchAllCategories();
      _featuredProducts = await _productRepository.fetchAllProducts();
    } catch (e) {
      // Handle error
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
