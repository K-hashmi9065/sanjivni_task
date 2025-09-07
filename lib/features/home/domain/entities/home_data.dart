import 'package:equatable/equatable.dart';
import '../../../../shared/models/product.dart';
import '../../../../shared/models/category.dart';

class HomeData extends Equatable {
  final List<Category> categories;
  final List<Product> topSellingProducts;
  final List<Product> newProducts;
  final List<Product> featuredProducts;

  const HomeData({
    required this.categories,
    required this.topSellingProducts,
    required this.newProducts,
    required this.featuredProducts,
  });

  @override
  List<Object?> get props => [
        categories,
        topSellingProducts,
        newProducts,
        featuredProducts,
      ];
}
