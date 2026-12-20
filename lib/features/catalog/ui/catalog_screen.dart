import 'package:e_commerce_app/core/di/di.dart';
import 'package:e_commerce_app/core/widgets/custom_app_bar.dart';
import 'package:e_commerce_app/core/widgets/error_view.dart';
import 'package:e_commerce_app/core/widgets/prime_product_card.dart';
import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';
import 'package:e_commerce_app/features/catalog/ui/cubit/catalog_cubit.dart';
import 'package:e_commerce_app/features/catalog/ui/cubit/catalog_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

enum CatalogType { brand, category }

class CatalogScreen extends StatefulWidget {
  final String title;
  final List<HomeProductEntity> products;
  final String? id;
  final CatalogType? type;

  const CatalogScreen({
    super.key,
    required this.title,
    this.products = const [],
    this.id,
    this.type,
  });

  @override
  State<CatalogScreen> createState() => _CatalogScreenState();
}

class _CatalogScreenState extends State<CatalogScreen> {
  late final CatalogCubit _catalogCubit;
  final ScrollController _scrollController = ScrollController();

  bool get _isApiCatalog =>
      widget.products.isEmpty && widget.id != null && widget.type != null;

  @override
  void initState() {
    super.initState();

    if (_isApiCatalog) {
      _catalogCubit = getIt<CatalogCubit>()
        ..getProducts(id: widget.id!, type: widget.type!.name);

      _scrollController.addListener(_onScroll);
    }
  }

  void _onScroll() {
    if (_scrollController.position.extentAfter < 300) {
      _catalogCubit.loadMore(id: widget.id!, type: widget.type!.name);
    }
  }

  Future<void> _refresh() async {
    await _catalogCubit.getProducts(id: widget.id!, type: widget.type!.name);
  }

  @override
  void dispose() {
    if (_isApiCatalog) {
      _scrollController.removeListener(_onScroll);
      _catalogCubit.close();
    }

    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: CustomAppBar(title: widget.title),
      body: _isApiCatalog
          ? BlocProvider.value(value: _catalogCubit, child: _buildApiCatalog())
          : _buildProducts(widget.products),
    );
  }

  Widget _buildApiCatalog() {
    return BlocBuilder<CatalogCubit, CatalogState>(
      builder: (context, state) {
        if (state.status == CatalogStatus.loading) {
          return const Center(child: CircularProgressIndicator());
        }

        if (state.status == CatalogStatus.failure && state.products.isEmpty) {
          return ErrorView(
            message:
                state.errorMessage ?? 'Something went wrong. Please try again.',
            onRetry: _refresh,
          );
        }

        if (state.products.isEmpty) {
          return RefreshIndicator(
            onRefresh: _refresh,
            child: ListView(
              physics: const AlwaysScrollableScrollPhysics(),
              children: [
                SizedBox(
                  height: MediaQuery.of(context).size.height * 0.65,
                  child: _emptyView(),
                ),
              ],
            ),
          );
        }

        return RefreshIndicator(
          onRefresh: _refresh,
          child: _buildGrid(
            products: state.products,
            isLoadingMore: state.isLoadingMore,
            hasMoreError: state.errorMessage != null,
            onRetry: () {
              _catalogCubit.loadMore(id: widget.id!, type: widget.type!.name);
            },
          ),
        );
      },
    );
  }

  Widget _buildProducts(List<HomeProductEntity> products) {
    return products.isEmpty ? _emptyView() : _buildGrid(products: products);
  }

  Widget _buildGrid({
    required List<HomeProductEntity> products,
    bool isLoadingMore = false,
    bool hasMoreError = false,
    VoidCallback? onRetry,
  }) {
    return GridView.builder(
      controller: _isApiCatalog ? _scrollController : null,
      physics: const AlwaysScrollableScrollPhysics(),
      padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 50.h),
      gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
        crossAxisSpacing: 12.w,
        mainAxisSpacing: 15.h,
        mainAxisExtent: 305.h,
      ),
      itemCount: products.length + (isLoadingMore || hasMoreError ? 1 : 0),
      itemBuilder: (context, index) {
        if (index < products.length) {
          return PrimeProductCard(product: products[index]);
        }

        if (hasMoreError) {
          return Center(
            child: ElevatedButton.icon(
              onPressed: onRetry,
              icon: const Icon(Icons.refresh),
              label: const Text('Try again'),
            ),
          );
        }

        return const Center(child: CircularProgressIndicator());
      },
    );
  }

  Widget _emptyView() {
    final colors = Theme.of(context).colorScheme;
    final textTheme = Theme.of(context).textTheme;

    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            Icons.inventory_2_outlined,
            size: 55.w,
            color: colors.onSurfaceVariant,
          ),
          SizedBox(height: 12.h),
          Text('No products found', style: textTheme.titleMedium),
        ],
      ),
    );
  }
}
