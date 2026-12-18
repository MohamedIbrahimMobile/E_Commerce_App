import 'package:e_commerce_app/core/di/di.dart';
import 'package:e_commerce_app/features/browse/domain/entities/brand_entity.dart';
import 'package:e_commerce_app/features/browse/domain/entities/category_entity.dart';
import 'package:e_commerce_app/features/browse/ui/cubit/browse_cubit.dart';
import 'package:e_commerce_app/features/browse/ui/cubit/browse_state.dart';
import 'package:e_commerce_app/features/catalog/ui/catalog_screen.dart';
import 'package:e_commerce_app/features/search/ui/cubit/search_cubit.dart';
import 'package:e_commerce_app/features/browse/ui/widgets/search_results_view.dart';
import 'package:e_commerce_app/features/browse/ui/widgets/browse_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'widgets/browse_brands_section.dart';
import 'widgets/browse_categories_section.dart';

class BrowseScreen extends StatefulWidget {
  const BrowseScreen({super.key});

  @override
  State<BrowseScreen> createState() => BrowseScreenState();
}

class BrowseScreenState extends State<BrowseScreen> {
  late final TextEditingController _searchController;
  late final FocusNode _searchFocusNode;

  void focusSearch() {
    _searchFocusNode.requestFocus();
  }

  @override
  void initState() {
    super.initState();

    _searchController = TextEditingController();
    _searchFocusNode = FocusNode();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;

      final cubit = context.read<BrowseCubit>();

      if (cubit.state.status == BrowseStatus.initial) {
        cubit.getBrowseData();
      }
    });
  }

  void _clearSearch(SearchCubit searchCubit) {
    _searchController.clear();
    searchCubit.search('');
    _searchFocusNode.unfocus();
    setState(() {});
  }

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
  void dispose() {
    _searchController.dispose();
    _searchFocusNode.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => getIt<SearchCubit>(),
      child: Scaffold(
        body: GestureDetector(
          behavior: HitTestBehavior.translucent,
          onTap: () {
            _searchFocusNode.unfocus();
          },
          child: SafeArea(
            child: BlocBuilder<BrowseCubit, BrowseState>(
              builder: (context, state) {
                if (state.status == BrowseStatus.initial ||
                    state.status == BrowseStatus.loading) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state.status == BrowseStatus.failure) {
                  return _buildErrorView(context, state);
                }

                final searchCubit = context.read<SearchCubit>();
                final hasQuery = _searchController.text.trim().isNotEmpty;

                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    BrowseSearchBar(
                      controller: _searchController,
                      focusNode: _searchFocusNode,
                      hasQuery: _searchController.text.isNotEmpty,
                      onChanged: (value) {
                        setState(() {});
                        searchCubit.search(value);
                      },
                      onSubmitted: (value) {
                        searchCubit.search(value);
                      },
                      onClear: () {
                        _clearSearch(searchCubit);
                      },
                    ),

                    Expanded(
                      child: hasQuery
                          ? SearchResultsView(
                              onRetry: () {
                                searchCubit.search(_searchController.text);
                              },
                            )
                          : _buildBrowseContent(state),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildBrowseContent(BrowseState state) {
    return SingleChildScrollView(
      padding: EdgeInsets.symmetric(vertical: 25.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          BrowseBrandsSection(
            brandsList: state.brands,
            onBrandTap: _openBrandCatalog,
          ),

          SizedBox(height: 40.h),

          BrowseCategoriesSection(
            categoriesList: state.categories,
            onCategoryTap: _openCategoryCatalog,
          ),
        ],
      ),
    );
  }

  Widget _buildErrorView(BuildContext context, BrowseState state) {
    final colors = Theme.of(context).colorScheme;

    return Center(
      child: Padding(
        padding: EdgeInsets.all(24.w),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline_rounded, size: 40.sp, color: colors.error),
            SizedBox(height: 12.h),
            Text(
              state.errorMessage ?? 'Something went wrong',
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 16.h),
            ElevatedButton(
              onPressed: () {
                context.read<BrowseCubit>().getBrowseData();
              },
              child: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
