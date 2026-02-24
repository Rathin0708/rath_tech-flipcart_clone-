import 'dart:convert';
import 'package:flutter/services.dart';
import '../models/product_model.dart';
import '../models/category_model.dart';

class MockApiService {
  // Mock network delay
  Future<void> _mockDelay() => Future.delayed(const Duration(milliseconds: 500));

  Future<List<Product>> getProducts() async {
    await _mockDelay();
    final String response = await rootBundle.loadString('assets/data/products.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Product.fromJson(json)).toList();
  }

  Future<List<Category>> getCategories() async {
    await _mockDelay();
    final String response = await rootBundle.loadString('assets/data/categories.json');
    final List<dynamic> data = json.decode(response);
    return data.map((json) => Category.fromJson(json)).toList();
  }

  // Add more mock methods as needed (auth, orders, etc.)
}
