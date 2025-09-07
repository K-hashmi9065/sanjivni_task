// ignore_for_file: avoid_print

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import '../bloc/home_bloc.dart';
import '../../../../shared/widgets/product_card.dart';
import '../../../../shared/widgets/category_card.dart';
import '../../../../core/constants/app_constants.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppConstants.backgroundColor,
      body: SafeArea(
        child: RefreshIndicator(
          onRefresh: () async {
            context.read<HomeBloc>().add(RefreshHomeData());
          },
          child: SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildHeader(context),
                _buildSearchBar(),
                _buildCategoriesSection(context),
                _buildTopSellingSection(context),
                _buildNewInSection(context),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(AppConstants.paddingMedium),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // Profile Picture
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              // border: Border.all(
              //   color: AppConstants.borderColor,
              //   width: 2,
              // ),
            ),
            child: ClipOval(
              child: Image.asset(
                'assets/images/Profile pic.png',
                fit: BoxFit.cover,
                errorBuilder: (context, error, stackTrace) => Container(
                  color: AppConstants.cardColor,
                  child: Icon(
                    Icons.person,
                    color: AppConstants.textSecondaryColor,
                  ),
                ),
              ),
            ),
          ),

          const SizedBox(width: AppConstants.paddingXLarge),

          // Gender Selector
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: AppConstants.paddingMedium,
              vertical: AppConstants.paddingSmall,
            ),
            decoration: BoxDecoration(
              color: AppConstants.cardColor,
              borderRadius: BorderRadius.circular(AppConstants.radiusLarge),
              border: Border.all(color: AppConstants.borderColor),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text(
                  'Men',
                  style: AppConstants.bodyMedium.copyWith(
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(width: AppConstants.paddingSmall),
                Image.asset(
                  'assets/images/arrowdown2.png',
                  width: 16,
                  height: 16,
                  color: AppConstants.textSecondaryColor,
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.keyboard_arrow_down,
                    size: 16,
                    color: AppConstants.textSecondaryColor,
                  ),
                ),
              ],
            ),
          ),

          const SizedBox(width: AppConstants.paddingXLarge),

          // Shopping Cart
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: AppConstants.primaryColor,
              borderRadius: BorderRadius.circular(AppConstants.radiusXLarge),
            ),
            child: IconButton(
              onPressed: () {
                // Navigate to cart
              },
              icon: Image.asset(
                'assets/images/Bag.png',
                width: 20,
                height: 20,
                color: Colors.white,
                errorBuilder: (context, error, stackTrace) =>
                    const Icon(Icons.shopping_bag, color: Colors.white),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(
        horizontal: AppConstants.paddingMedium,
      ),
      child: Container(
        padding: const EdgeInsets.symmetric(
          horizontal: AppConstants.paddingMedium,
          vertical: AppConstants.paddingSmall,
        ),
        decoration: BoxDecoration(
          color: AppConstants.secondaryColor,
          borderRadius: BorderRadius.circular(AppConstants.radiusXLarge),
        ),
        child: Row(
          children: [
            Image.asset(
              'assets/images/searchnormal1.png',
              width: 25,
              height: 25,
              color: AppConstants.textSecondaryColor,
              errorBuilder: (context, error, stackTrace) =>
                  Icon(Icons.search, color: AppConstants.textSecondaryColor),
            ),
            const SizedBox(width: AppConstants.paddingMedium),
            Expanded(
              child: TextField(
                decoration: InputDecoration(
                  hintText: 'Search',
                  fillColor: AppConstants.secondaryColor,
                  hintStyle: AppConstants.bodyMedium.copyWith(
                    color: AppConstants.textSecondaryColor,
                  ),
                  border: InputBorder.none,
                  focusedBorder: InputBorder.none,
                  enabledBorder: InputBorder.none,
                  disabledBorder: InputBorder.none,
                  errorBorder: InputBorder.none,
                  focusedErrorBorder: InputBorder.none,
                  contentPadding: EdgeInsets.zero,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildCategoriesSection(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is HomeError) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text('Error: ${state.message}'),
                ElevatedButton(
                  onPressed: () {
                    context.read<HomeBloc>().add(LoadHomeData());
                  },
                  child: const Text('Retry'),
                ),
              ],
            ),
          );
        }
        if (state is HomeLoaded) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Categories', style: AppConstants.headingSmall),
                    TextButton(
                      onPressed: () {
                        context.go('/categories');
                      },
                      child: Text(
                        'See All',
                        style: AppConstants.bodyMedium.copyWith(
                          color: AppConstants.textPrimaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 120,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium,
                  ),
                  itemCount: state.homeData.categories.length,
                  itemBuilder: (context, index) {
                    final category = state.homeData.categories[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < state.homeData.categories.length - 1
                            ? AppConstants.paddingMedium
                            : 0,
                      ),
                      child: CategoryCard(
                        category: category,
                        onTap: () {
                          context.go('/categories');
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildTopSellingSection(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is HomeError) {
          return const SizedBox.shrink();
        }
        if (state is HomeLoaded) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text('Top Selling', style: AppConstants.headingSmall),
                    TextButton(
                      onPressed: () {
                        // Navigate to all top selling products
                      },
                      child: Text(
                        'See All',
                        style: AppConstants.bodyMedium.copyWith(
                          color: AppConstants.textPrimaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 280,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium,
                  ),
                  itemCount: state.homeData.topSellingProducts.length,
                  itemBuilder: (context, index) {
                    final product = state.homeData.topSellingProducts[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        right:
                            index < state.homeData.topSellingProducts.length - 1
                            ? AppConstants.paddingMedium
                            : 0,
                      ),
                      child: ProductCard(
                        product: product,
                        onTap: () {
                          // Navigate to product details
                        },
                        onFavoriteToggle: () {
                          // Toggle favorite
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }

  Widget _buildNewInSection(BuildContext context) {
    return BlocBuilder<HomeBloc, HomeState>(
      builder: (context, state) {
        if (state is HomeLoading) {
          return const Center(child: CircularProgressIndicator());
        }
        if (state is HomeError) {
          return const SizedBox.shrink();
        }
        if (state is HomeLoaded) {
          return Column(
            children: [
              Padding(
                padding: const EdgeInsets.all(AppConstants.paddingMedium),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Text(
                      'New In',
                      style: AppConstants.headingSmall.copyWith(
                        color: AppConstants.primaryColor,
                      ),
                    ),
                    TextButton(
                      onPressed: () {
                        // Navigate to all new products
                      },
                      child: Text(
                        'See All',
                        style: AppConstants.bodyMedium.copyWith(
                          color: AppConstants.textPrimaryColor,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(
                height: 280,
                child: ListView.builder(
                  scrollDirection: Axis.horizontal,
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppConstants.paddingMedium,
                  ),
                  itemCount: state.homeData.newProducts.length,
                  itemBuilder: (context, index) {
                    final product = state.homeData.newProducts[index];
                    return Padding(
                      padding: EdgeInsets.only(
                        right: index < state.homeData.newProducts.length - 1
                            ? AppConstants.paddingMedium
                            : 0,
                      ),
                      child: ProductCard(
                        product: product,
                        onTap: () {
                          // Navigate to product details
                        },
                        onFavoriteToggle: () {
                          // Toggle favorite
                        },
                      ),
                    );
                  },
                ),
              ),
            ],
          );
        }
        return const SizedBox.shrink();
      },
    );
  }
}
