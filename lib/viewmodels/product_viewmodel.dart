import 'package:flutter/material.dart';
import '../models/product_model.dart';
import '../repositories/product_repository.dart';

class ProductViewModel with ChangeNotifier {
  final ProductRepository _productRepository;

  ProductViewModel(this._productRepository);

  List<Product> _products = [];
  Product? _selectedProduct;
  bool _isLoading = false;
  String _currentCategory = '';

  List<Product> get products => _products;
  Product? get selectedProduct => _selectedProduct;
  bool get isLoading => _isLoading;

  Future<void> loadProductsByCategory(String category) async {
    _isLoading = true;
    _currentCategory = category;
    notifyListeners();

    try {
      _products = await _productRepository.fetchProductsByCategory(category);
    } catch (e) {
      // Error handling
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> loadProductDetails(String id) async {
    _isLoading = true;
    notifyListeners();

    try {
      _selectedProduct = await _productRepository.getProductById(id);
    } catch (e) {
      // Error handling
    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }
}
