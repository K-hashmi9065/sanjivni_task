// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import '../models/category.dart';
import '../../core/constants/app_constants.dart';

class CategoryCard extends StatelessWidget {
  final Category category;
  final VoidCallback? onTap;
  final bool isSelected;

  const CategoryCard({
    super.key,
    required this.category,
    this.onTap,
    this.isSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: SizedBox(
        width: 80,
        child: Column(
          children: [
            // Category Image
            Container(
              width: 70,
              height: 70,
              decoration: BoxDecoration(
                color: isSelected
                    ? AppConstants.primaryColor.withValues(alpha: 0.1)
                    : AppConstants.cardColor,
                shape: BoxShape.circle,
                border: Border.all(
                  color: isSelected
                      ? AppConstants.primaryColor
                      : AppConstants.borderColor,
                  width: isSelected ? 2 : 1,
                ),
                boxShadow: AppConstants.cardShadow,
              ),
              child: ClipOval(child: _buildCategoryImage()),
            ),

            const SizedBox(height: AppConstants.paddingSmall),

            // Category Name
            Text(
              category.name,
              style: AppConstants.bodySmall.copyWith(
                fontWeight: isSelected ? FontWeight.w600 : FontWeight.normal,
                color: isSelected
                    ? AppConstants.primaryColor
                    : AppConstants.textSecondaryColor,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoryImage() {
    print('Loading category image: ${category.imageUrl}');

    // For now, using a placeholder. In real app, you'd use CachedNetworkImage
    if (category.imageUrl.startsWith('http')) {
      return Image.network(
        category.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) => Container(
          color: AppConstants.cardColor,
          child: Icon(Icons.category, color: AppConstants.textSecondaryColor),
        ),
      );
    } else {
      // Local asset image
      return Image.asset(
        category.imageUrl,
        fit: BoxFit.cover,
        errorBuilder: (context, error, stackTrace) {
          print('Error loading image: ${category.imageUrl} - $error');
          return Container(
            color: AppConstants.cardColor,
            child: Icon(Icons.category, color: AppConstants.textSecondaryColor),
          );
        },
      );
    }
  }
}
