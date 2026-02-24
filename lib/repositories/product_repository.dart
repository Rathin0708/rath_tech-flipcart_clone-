import '../models/product_model.dart';
import '../services/mock_api_service.dart';

class ProductRepository {
  final MockApiService _apiService;

  ProductRepository(this._apiService);

  Future<List<Product>> fetchAllProducts() => _apiService.getProducts();

  Future<List<Product>> fetchProductsByCategory(String category) async {
    final products = await _apiService.getProducts();
    return products.where((p) => p.category == category).toList();
  }

  Future<Product> getProductById(String id) async {
    final products = await _apiService.getProducts();
    return products.firstWhere((p) => p.id == id);
  }
}
