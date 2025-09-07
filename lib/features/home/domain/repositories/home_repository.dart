import '../entities/home_data.dart';
import '../../../../shared/models/product.dart';
import '../../../../shared/models/category.dart';

abstract class HomeRepository {
  Future<HomeData> getHomeData();
  Future<List<Category>> getCategories();
  Future<List<Product>> getTopSellingProducts();
  Future<List<Product>> getNewProducts();
  Future<List<Product>> getFeaturedProducts();
}
