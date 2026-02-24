import '../models/category_model.dart';
import '../services/mock_api_service.dart';

class CategoryRepository {
  final MockApiService _apiService;

  CategoryRepository(this._apiService);

  Future<List<Category>> fetchAllCategories() => _apiService.getCategories();
}
