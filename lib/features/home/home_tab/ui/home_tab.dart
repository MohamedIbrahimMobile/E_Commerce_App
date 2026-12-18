import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/features/browse/domain/entities/brand_entity.dart';
import 'package:e_commerce_app/features/browse/domain/entities/category_entity.dart';
import 'package:e_commerce_app/features/browse/ui/cubit/browse_cubit.dart';
import 'package:e_commerce_app/features/browse/ui/cubit/browse_state.dart';
import 'package:e_commerce_app/features/browse/ui/widgets/brand_card.dart';
import 'package:e_commerce_app/features/catalog/ui/catalog_screen.dart';
import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/cubit/home_cubit.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/cubit/home_state.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/widgets/prime_banner.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/widgets/prime_product_card.dart';
import 'package:e_commerce_app/features/home/home_tab/ui/widgets/prime_section_header.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HomeTab extends StatefulWidget {
  final VoidCallback onOpenBrowse;

  const HomeTab({super.key, required this.onOpenBrowse});

  @override
  State<HomeTab> createState() => _HomeTabState();
}

class _HomeTabState extends State<HomeTab> {
  ColorScheme get _color => Theme.of(context).colorScheme;
  TextTheme get _textTheme => Theme.of(context).textTheme;
  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  void _openBrandCatalog(BrandEntity brand) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CatalogScreen(
          title: brand.name,
          id: brand.id,
          type: CatalogType.brand,
        ),
      ),
    );
  }

  void _openCategoryCatalog(CategoryEntity category) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => CatalogScreen(
          title: category.name,
          id: category.id,
          type: CatalogType.category,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(vertical: 20.h),
        child: BlocBuilder<HomeCubit, HomeState>(
          builder: (context, state) {
            if (state.status == HomeStatus.loading ||
                state.status == HomeStatus.initial) {
              return _sectionLoading();
            }

            if (state.status == HomeStatus.failure) {
              return _sectionError(
                message: 'Failed to load products',
                onRetry: () => context.read<HomeCubit>().getHomeProducts(),
              );
            }

            return Column(
              children: [
                PrimeBanner(products: state.featuredProducts.take(3).toList()),

                SizedBox(height: 30.h),

                PrimeSectionHeader(
                  title: 'Shop by Category',
                  onViewAll: widget.onOpenBrowse,
                ),
                SizedBox(height: 15.h),
                _categorySection(),

                SizedBox(height: 30.h),

                _specialOffers(
                  products: state.randomOffers,
                  onViewAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CatalogScreen(
                          title: 'Special Offers',
                          products: state.specialOffers,
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 30.h),

                _productSection(
                  title: 'Featured Products',
                  products: state.featuredProducts,
                  onViewAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CatalogScreen(
                          title: 'Featured Products',
                          products: state.featuredProducts,
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 30.h),

                PrimeSectionHeader(
                  title: 'Featured Brands',
                  onViewAll: widget.onOpenBrowse,
                ),
                SizedBox(height: 15.h),
                _featuredBrands(),

                SizedBox(height: 30.h),

                _productSection(
                  title: 'Best Sellers',
                  products: state.bestSellers,
                  onViewAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CatalogScreen(
                          title: 'Best Sellers',
                          products: state.bestSellers,
                        ),
                      ),
                    );
                  },
                ),

                SizedBox(height: 30.h),

                _productSection(
                  title: 'Top Rated',
                  products: state.topRated,
                  onViewAll: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => CatalogScreen(
                          title: 'Top Rated',
                          products: state.topRated,
                        ),
                      ),
                    );
                  },
                ),
              ],
            );
          },
        ),
      ),
    );
  }

  // Categories
  Widget _categorySection() {
    return BlocBuilder<BrowseCubit, BrowseState>(
      builder: (context, state) {
        if (state.status == BrowseStatus.loading ||
            state.status == BrowseStatus.initial) {
          return _sectionLoading(height: 120.h);
        }

        if (state.status == BrowseStatus.failure) {
          return _sectionError(
            message: 'Failed to load categories',
            onRetry: () => context.read<BrowseCubit>().getBrowseData(),
          );
        }

        if (state.categories.isEmpty) {
          return _emptyView(message: 'No categories available', height: 120.h);
        }

        final categories = state.categories.take(6).toList();

        return SizedBox(
          height: 140.h,
          child: ListView.separated(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            scrollDirection: Axis.horizontal,
            itemCount: categories.length,
            separatorBuilder: (_, _) => SizedBox(width: 15.w),
            itemBuilder: (context, index) {
              final category = categories[index];

              return _categoryCard(category);
            },
          ),
        );
      },
    );
  }

  Widget _categoryCard(CategoryEntity category) {
    return GestureDetector(
      onTap: () => _openCategoryCatalog(category),
      child: SizedBox(
        width: 85.w,
        child: Column(
          spacing: 10.h,
          children: [
            Container(
              height: 80.h,
              width: 80.w,
              decoration: BoxDecoration(
                border: Border.all(width: 2, color: _color.primary),
                shape: BoxShape.circle,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(50.r),
                child: Image.network(
                  category.image,
                  width: double.infinity,
                  height: double.infinity,
                  fit: BoxFit.cover,
                  errorBuilder: (_, _, _) {
                    return Icon(Icons.category_outlined, color: _color.primary);
                  },
                ),
              ),
            ),
            Text(
              category.name.toUpperCase(),
              style: _textTheme.labelMedium,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }

  // Special Offers
  Widget _specialOffers({
    required List<HomeProductEntity> products,
    required VoidCallback onViewAll,
  }) {
    final backgroundColor = _isDark
        ? _color.surfaceContainerHigh
        : _color.primaryContainer;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 15.h),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(20.w),
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 5.w),
            child: Row(
              spacing: 10.w,
              children: [
                Icon(
                  Icons.sell_outlined,
                  size: 18.w,
                  color: _color.primary,
                  fontWeight: FontWeight.bold,
                ),
                Text(
                  'Special Offers',
                  style: Theme.of(
                    context,
                  ).textTheme.headlineMedium?.copyWith(color: AppColors.white),
                ),
                const Spacer(),
                ViewAllLink(
                  onTap: onViewAll,
                  color: _isDark ? _color.primary : _color.onPrimary,
                ),
              ],
            ),
          ),

          SizedBox(height: 12.w),

          if (products.isEmpty)
            _emptyView(message: 'No special offers available', height: 120.h)
          else
            Row(
              spacing: 8.w,
              children: products.map((product) {
                return Expanded(child: PrimeProductCard(product: product));
              }).toList(),
            ),
        ],
      ),
    );
  }

  // Product Sections
  Widget _productSection({
    required String title,
    required List<HomeProductEntity> products,
    required VoidCallback onViewAll,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        PrimeSectionHeader(title: title, onViewAll: onViewAll),

        SizedBox(height: 15.w),

        if (products.isEmpty)
          _emptyView(message: 'No products available', height: 120.h)
        else
          _listProducts(products.take(10).toList()),
      ],
    );
  }

  Widget _listProducts(List<HomeProductEntity> products) {
    return SizedBox(
      height: 310.h,
      child: ListView.separated(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
        scrollDirection: Axis.horizontal,
        itemCount: products.length,
        separatorBuilder: (_, _) => SizedBox(width: 10.w),
        itemBuilder: (context, index) {
          return SizedBox(
            width: 190.w,
            child: PrimeProductCard(product: products[index]),
          );
        },
      ),
    );
  }

  // Brands
  Widget _featuredBrands() {
    return BlocBuilder<BrowseCubit, BrowseState>(
      builder: (context, state) {
        if (state.status == BrowseStatus.loading ||
            state.status == BrowseStatus.initial) {
          return _sectionLoading(height: 140.h);
        }

        if (state.status == BrowseStatus.failure) {
          return _sectionError(
            message: 'Failed to load brands',
            onRetry: () => context.read<BrowseCubit>().getBrowseData(),
          );
        }

        if (state.brands.isEmpty) {
          return _emptyView(message: 'No brands available', height: 120.h);
        }

        final brands = state.brands.take(6).toList();

        return Container(
          margin: EdgeInsets.symmetric(horizontal: 20.w),
          child: GridView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              mainAxisSpacing: 10.h,
              crossAxisSpacing: 10.w,
              mainAxisExtent: 100.h,
            ),
            itemCount: brands.length,
            itemBuilder: (context, index) {
              return BrandCard(
                brand: brands[index],
                onTap: () => _openBrandCatalog(brands[index]),
              );
            },
          ),
        );
      },
    );
  }

  // Shared States
  Widget _sectionLoading({double height = 360}) {
    return SizedBox(
      height: height,
      child: const Center(child: CircularProgressIndicator()),
    );
  }

  Widget _sectionError({
    required String message,
    required VoidCallback onRetry,
  }) {
    return SizedBox(
      height: 120.h,
      child: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(message, style: _textTheme.bodyMedium),
            TextButton(onPressed: onRetry, child: const Text('Retry')),
          ],
        ),
      ),
    );
  }

  Widget _emptyView({required String message, double height = 120}) {
    return SizedBox(
      height: height,
      child: Center(
        child: Text(
          message,
          style: _textTheme.bodyMedium?.copyWith(
            color: _color.onSurfaceVariant,
          ),
        ),
      ),
    );
  }
}
