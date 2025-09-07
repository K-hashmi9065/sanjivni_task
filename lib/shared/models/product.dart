import 'package:equatable/equatable.dart';

class Product extends Equatable {
  final String id;
  final String name;
  final String description;
  final double price;
  final double? originalPrice;
  final String imageUrl;
  final List<String> images;
  final String category;
  final bool isFavorite;
  final bool isNew;
  final bool isTopSelling;
  final double rating;
  final int reviewCount;
  final List<String> sizes;
  final List<String> colors;
  final int stockQuantity;
  final String brand;

  const Product({
    required this.id,
    required this.name,
    required this.description,
    required this.price,
    this.originalPrice,
    required this.imageUrl,
    required this.images,
    required this.category,
    this.isFavorite = false,
    this.isNew = false,
    this.isTopSelling = false,
    this.rating = 0.0,
    this.reviewCount = 0,
    required this.sizes,
    required this.colors,
    this.stockQuantity = 0,
    required this.brand,
  });

  bool get hasDiscount => originalPrice != null && originalPrice! > price;
  double get discountPercentage => hasDiscount
      ? ((originalPrice! - price) / originalPrice! * 100).roundToDouble()
      : 0.0;

  Product copyWith({
    String? id,
    String? name,
    String? description,
    double? price,
    double? originalPrice,
    String? imageUrl,
    List<String>? images,
    String? category,
    bool? isFavorite,
    bool? isNew,
    bool? isTopSelling,
    double? rating,
    int? reviewCount,
    List<String>? sizes,
    List<String>? colors,
    int? stockQuantity,
    String? brand,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      originalPrice: originalPrice ?? this.originalPrice,
      imageUrl: imageUrl ?? this.imageUrl,
      images: images ?? this.images,
      category: category ?? this.category,
      isFavorite: isFavorite ?? this.isFavorite,
      isNew: isNew ?? this.isNew,
      isTopSelling: isTopSelling ?? this.isTopSelling,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      sizes: sizes ?? this.sizes,
      colors: colors ?? this.colors,
      stockQuantity: stockQuantity ?? this.stockQuantity,
      brand: brand ?? this.brand,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    description,
    price,
    originalPrice,
    imageUrl,
    images,
    category,
    isFavorite,
    isNew,
    isTopSelling,
    rating,
    reviewCount,
    sizes,
    colors,
    stockQuantity,
    brand,
  ];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'originalPrice': originalPrice,
      'imageUrl': imageUrl,
      'images': images,
      'category': category,
      'isFavorite': isFavorite,
      'isNew': isNew,
      'isTopSelling': isTopSelling,
      'rating': rating,
      'reviewCount': reviewCount,
      'sizes': sizes,
      'colors': colors,
      'stockQuantity': stockQuantity,
      'brand': brand,
    };
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      name: json['name'] as String,
      description: json['description'] as String,
      price: (json['price'] as num).toDouble(),
      originalPrice: json['originalPrice'] != null
          ? (json['originalPrice'] as num).toDouble()
          : null,
      imageUrl: json['imageUrl'] as String,
      images: List<String>.from(json['images'] as List),
      category: json['category'] as String,
      isFavorite: json['isFavorite'] as bool? ?? false,
      isNew: json['isNew'] as bool? ?? false,
      isTopSelling: json['isTopSelling'] as bool? ?? false,
      rating: (json['rating'] as num?)?.toDouble() ?? 0.0,
      reviewCount: json['reviewCount'] as int? ?? 0,
      sizes: List<String>.from(json['sizes'] as List),
      colors: List<String>.from(json['colors'] as List),
      stockQuantity: json['stockQuantity'] as int? ?? 0,
      brand: json['brand'] as String,
    );
  }
}
