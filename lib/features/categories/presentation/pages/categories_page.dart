import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/constants/app_constants.dart';
import '../../../../shared/models/category.dart';

class CategoriesPage extends StatelessWidget {
  const CategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildHeader(context),
            Expanded(child: _buildCategoriesList()),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Back Button
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppConstants.secondaryColor,
              borderRadius: BorderRadius.circular(AppConstants.radiusXLarge),
              boxShadow: AppConstants.cardShadow,
            ),
            child: IconButton(
              onPressed: () => context.go('/'),
              icon: Image.asset(
                'assets/images/arrowleft2.png',
                width: 20,
                height: 20,
                color: AppConstants.textPrimaryColor,
              ),
            ),
          ),
          const SizedBox(height: AppConstants.paddingXLarge),

          // Title
          Text(
            'Shop by Categories',
            style: AppConstants.headingMedium.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoriesList() {
    // Using the same mock data from home repository
    final categories = _getMockCategories();

    return ListView.builder(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
      ),
      itemCount: categories.length,
      itemBuilder: (context, index) {
        final category = categories[index];
        return Padding(
          padding: const EdgeInsets.only(bottom: AppConstants.paddingMedium),
          child: _buildCategoryItem(category),
        );
      },
    );
  }

  Widget _buildCategoryItem(Category category) {
    return Container(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      decoration: BoxDecoration(
        color: AppConstants.cardColor,
        borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
        boxShadow: AppConstants.cardShadow,
      ),
      child: Row(
        children: [
          // Category Image
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(AppConstants.radiusMedium),
              child: Image.asset(
                category.imageUrl,
                width: 60,
                height: 60,
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    color: AppConstants.borderColor,
                    borderRadius: BorderRadius.circular(
                      AppConstants.radiusMedium,
                    ),
                  ),
                  child: const Icon(
                    Icons.image,
                    color: AppConstants.textSecondaryColor,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(width: AppConstants.paddingMedium),
          // Category Info
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  category.name,
                  style: AppConstants.bodyLarge.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppConstants.textPrimaryColor,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  '${category.productCount} products',
                  style: AppConstants.bodySmall.copyWith(
                    color: AppConstants.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // Mock data method (same as in home repository)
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
}
