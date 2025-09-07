import 'package:equatable/equatable.dart';

class Category extends Equatable {
  final String id;
  final String name;
  final String imageUrl;
  final String? description;
  final int productCount;
  final bool isActive;

  const Category({
    required this.id,
    required this.name,
    required this.imageUrl,
    this.description,
    this.productCount = 0,
    this.isActive = true,
  });

  Category copyWith({
    String? id,
    String? name,
    String? imageUrl,
    String? description,
    int? productCount,
    bool? isActive,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      imageUrl: imageUrl ?? this.imageUrl,
      description: description ?? this.description,
      productCount: productCount ?? this.productCount,
      isActive: isActive ?? this.isActive,
    );
  }

  @override
  List<Object?> get props => [
    id,
    name,
    imageUrl,
    description,
    productCount,
    isActive,
  ];

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'imageUrl': imageUrl,
      'description': description,
      'productCount': productCount,
      'isActive': isActive,
    };
  }

  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] as String,
      name: json['name'] as String,
      imageUrl: json['imageUrl'] as String,
      description: json['description'] as String?,
      productCount: json['productCount'] as int? ?? 0,
      isActive: json['isActive'] as bool? ?? true,
    );
  }
}
