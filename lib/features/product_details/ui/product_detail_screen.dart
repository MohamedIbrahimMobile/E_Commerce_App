import 'package:e_commerce_app/core/di/di.dart';
import 'package:e_commerce_app/core/widgets/custom_app_bar.dart';
import 'package:e_commerce_app/core/widgets/error_view.dart';
import 'package:e_commerce_app/features/product_details/ui/cubit/product_details_cubit.dart';
import 'package:e_commerce_app/features/product_details/ui/cubit/product_details_state.dart';
import 'package:e_commerce_app/features/product_details/ui/widgets/product_bottom_bar.dart';
import 'package:e_commerce_app/features/product_details/ui/widgets/product_description_card.dart';
import 'package:e_commerce_app/features/product_details/ui/widgets/product_image_gallery.dart';
import 'package:e_commerce_app/features/product_details/ui/widgets/product_info_section.dart';
import 'package:e_commerce_app/features/product_details/ui/widgets/product_reviews_section.dart';
import 'package:e_commerce_app/features/product_details/ui/widgets/product_stock_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class ProductDetailScreen extends StatefulWidget {
  final String productId;

  const ProductDetailScreen({super.key, required this.productId});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  int selectedQuantity = 1;

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) =>
          getIt<ProductDetailsCubit>()..getProductDetails(widget.productId),
      child: BlocBuilder<ProductDetailsCubit, ProductDetailsState>(
        builder: (context, state) {
          if (state.status == ProductDetailsStatus.initial ||
              state.status == ProductDetailsStatus.loading) {
            return Scaffold(
              appBar: CustomAppBar(title: 'Product Details'),
              body: const Center(child: CircularProgressIndicator()),
            );
          }

          if (state.status == ProductDetailsStatus.failure) {
            return Scaffold(
              appBar: CustomAppBar(title: 'Product Details'),
              body: ErrorView(
                message:
                    state.message ?? 'Something went wrong. Please try again.',
                onRetry: () {
                  context.read<ProductDetailsCubit>().getProductDetails(
                    widget.productId,
                  );
                },
              ),
            );
          }

          final product = state.product;

          if (product == null) {
            return Scaffold(
              appBar: CustomAppBar(title: 'Product Details'),
              body: const Center(child: Text('Product not found.')),
            );
          }

          return Scaffold(
            appBar: CustomAppBar(title: 'Product Details'),
            body: SafeArea(
              child: Column(
                children: [
                  Expanded(
                    child: RefreshIndicator(
                      onRefresh: () async {
                        await context
                            .read<ProductDetailsCubit>()
                            .getProductDetails(widget.productId);
                      },
                      child: SingleChildScrollView(
                        physics: const AlwaysScrollableScrollPhysics(),
                        padding: EdgeInsets.symmetric(vertical: 10.h),
                        child: Column(
                          children: [
                            ProductImageGallery(
                              imageCover: product.imageCover,
                              images: product.images,
                            ),
                            Padding(
                              padding: EdgeInsets.symmetric(horizontal: 20.w),
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  SizedBox(height: 16.h),

                                  ProductInfoSection(product: product),
                                  SizedBox(height: 16.h),

                                  ProductStockCard(
                                    quantity: product.quantity,
                                    selectedQuantity: selectedQuantity,
                                    onQuantityChanged: (value) {
                                      setState(() {
                                        selectedQuantity = value;
                                      });
                                    },
                                  ),
                                  SizedBox(height: 16.h),

                                  ProductDescriptionCard(product: product),
                                  SizedBox(height: 20.h),

                                  ProductReviewsSection(
                                    reviews: product.reviews,
                                  ),
                                  SizedBox(height: 20.h),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
                  ProductBottomBar(
                    product: product,
                    quantity: selectedQuantity,
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
