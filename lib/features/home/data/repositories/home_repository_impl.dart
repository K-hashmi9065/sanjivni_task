import '../../domain/repositories/home_repository.dart';
import '../../domain/entities/home_data.dart';
import '../../../../shared/models/product.dart';
import '../../../../shared/models/category.dart';

class HomeRepositoryImpl implements HomeRepository {
  @override
  Future<HomeData> getHomeData() async {
    // Simulate API call delay
    await Future.delayed(const Duration(milliseconds: 1000));

    // Return mock data based on the Figma design
    return HomeData(
      categories: _getMockCategories(),
      topSellingProducts: _getMockTopSellingProducts(),
      newProducts: _getMockNewProducts(),
      featuredProducts: _getMockFeaturedProducts(),
    );
  }

  @override
  Future<List<Category>> getCategories() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _getMockCategories();
  }

  @override
  Future<List<Product>> getTopSellingProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _getMockTopSellingProducts();
  }

  @override
  Future<List<Product>> getNewProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _getMockNewProducts();
  }

  @override
  Future<List<Product>> getFeaturedProducts() async {
    await Future.delayed(const Duration(milliseconds: 500));
    return _getMockFeaturedProducts();
  }

  List<Category> _getMockCategories() {
    return [
      const Category(
        id: '1',
        name: 'Hoodies',
        imageUrl: 'assets/images/Hoodies.png',
        productCount: 45,
      ),
      const Category(
        id: '2',
        name: 'Shorts',
        imageUrl: 'assets/images/Shorts.png',
        productCount: 32,
      ),
      const Category(
        id: '3',
        name: 'Shoes',
        imageUrl: 'assets/images/Shoes.png',
        productCount: 78,
      ),
      const Category(
        id: '4',
        name: 'Bag',
        imageUrl: 'assets/images/Bag1.png',
        productCount: 23,
      ),
      const Category(
        id: '5',
        name: 'Accessories',
        imageUrl: 'assets/images/Accessories.png',
        productCount: 56,
      ),
    ];
  }

  List<Product> _getMockTopSellingProducts() {
    return [
      const Product(
        id: '1',
        name: "Men's Harrington Jacket",
        description: 'Classic Harrington jacket with modern fit',
        price: 168.00,
        imageUrl: "assets/images/Men's Harrington Jacket.png",
        images: ["assets/images/Men's Harrington Jacket.png"],
        category: 'Jackets',
        isTopSelling: true,
        rating: 0.0,
        reviewCount: 0,
        sizes: ['S', 'M', 'L', 'XL'],
        colors: ['Olive Green'],
        brand: 'Classic Wear',
      ),
      const Product(
        id: '2',
        name: 'Max Ciro Men\'s Slides',
        description: 'Comfortable and stylish slides for everyday wear',
        price: 55.00,
        originalPrice: 100.00,
        imageUrl: "assets/images/Max Cirro Men's Slides.png",
        images: ["assets/images/Max Cirro Men's Slides.png"],
        category: 'Footwear',
        isTopSelling: true,
        rating: 0.0,
        reviewCount: 0,
        sizes: ['7', '8', '9', '10', '11'],
        colors: ['Black'],
        brand: 'Max Ciro',
      ),
      const Product(
        id: '3',
        name: 'Navy Blue Bomber Jacket',
        description: 'Trendy bomber jacket perfect for casual outings',
        price: 66.00,
        imageUrl: "assets/images/Men shirts.png",
        images: ["assets/images/Men shirts.png"],
        category: 'Jackets',
        isTopSelling: true,
        rating: 0.0,
        reviewCount: 0,
        sizes: ['S', 'M', 'L', 'XL'],
        colors: ['Navy Blue'],
        brand: 'Urban Style',
      ),
    ];
  }

  List<Product> _getMockNewProducts() {
    return [
      const Product(
        id: '4',
        name: 'Premium Cotton T-Shirt',
        description: 'Ultra-soft cotton t-shirt with modern cut',
        price: 45.00,
        imageUrl: 'assets/images/New1.png',
        images: ['assets/images/New1.png'],
        category: 'T-Shirts',
        isNew: true,
        rating: 4.9,
        reviewCount: 67,
        sizes: ['XS', 'S', 'M', 'L', 'XL', 'XXL'],
        colors: ['White', 'Black', 'Gray'],
        brand: 'Premium Basics',
      ),
      const Product(
        id: '5',
        name: 'Denim Jeans',
        description: 'Classic fit denim jeans with stretch comfort',
        price: 89.00,
        imageUrl: 'assets/images/New2.png',
        images: ['assets/images/New2.png'],
        category: 'Jeans',
        isNew: true,
        rating: 4.5,
        reviewCount: 43,
        sizes: ['30x32', '32x32', '34x32', '36x32'],
        colors: ['Blue'],
        brand: 'Denim Co.',
      ),
    ];
  }

  List<Product> _getMockFeaturedProducts() {
    return [
      const Product(
        id: '6',
        name: 'Leather Crossbody Bag',
        description: 'Stylish leather crossbody bag for everyday use',
        price: 120.00,
        imageUrl: 'assets/images/Bag1.png',
        images: ['assets/images/Bag1.png'],
        category: 'Bags',
        rating: 4.8,
        reviewCount: 98,
        sizes: ['One Size'],
        colors: ['Brown', 'Black'],
        brand: 'Leather Craft',
      ),
      const Product(
        id: '7',
        name: 'Wireless Headphones',
        description: 'Premium wireless headphones with noise cancellation',
        price: 199.00,
        imageUrl: 'assets/images/Profile pic.png',
        images: ['assets/images/Profile pic.png'],
        category: 'Electronics',
        rating: 4.7,
        reviewCount: 234,
        sizes: ['One Size'],
        colors: ['Black', 'White'],
        brand: 'AudioTech',
      ),
    ];
  }
}
