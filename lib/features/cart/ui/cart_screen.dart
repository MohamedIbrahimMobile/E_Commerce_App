import 'package:e_commerce_app/core/utils/app_routes.dart';
import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/core/utils/dialog_utils.dart';
import 'package:e_commerce_app/core/widgets/custom_app_bar.dart';
import 'package:e_commerce_app/core/widgets/error_view.dart';
import 'package:e_commerce_app/core/widgets/quantity_selector.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../domain/entities/cart_entity.dart';
import '../domain/entities/cart_item_entity.dart';
import 'cubit/cart_cubit.dart';
import 'cubit/cart_state.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  bool isViewDetails = false;

  ColorScheme get colors => Theme.of(context).colorScheme;
  TextTheme get textTheme => Theme.of(context).textTheme;

  void _confirmRemoveItemFromCart(CartItemEntity item) {
    DialogUtils.showMessage(
      context: context,
      title: 'Remove Item',
      message: 'Are you sure you want to remove the product from your bag?',
      posActionName: 'Remove',
      isDestructive: true,
      posAction: () {
        context.read<CartCubit>().removeFromCart(item.productId);
      },
      negActionName: 'Cancel',
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CartCubit, CartState>(
      builder: (context, state) {
        final cart = context.read<CartCubit>().cart;

        return Scaffold(
          appBar: CustomAppBar(title: 'Shopping Bag', isBagScreen: true),
          body: state is CartLoadingState && cart == null
              ? const Center(child: CircularProgressIndicator())
              : state is CartErrorState && cart == null
              ? ErrorView(
                  message: state.message,
                  onRetry: () {
                    context.read<CartCubit>().getCart();
                  },
                )
              : cart == null || cart.isEmpty
              ? RefreshIndicator(
                  onRefresh: () {
                    return context.read<CartCubit>().getCart();
                  },
                  child: ListView(
                    physics: const AlwaysScrollableScrollPhysics(),
                    children: [
                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.65,
                        child: _emptyCart(),
                      ),
                    ],
                  ),
                )
              : RefreshIndicator(
                  onRefresh: () {
                    return context.read<CartCubit>().getCart();
                  },
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 24.h),
                    itemCount: cart.items.length,
                    separatorBuilder: (_, _) => SizedBox(height: 12.h),
                    itemBuilder: (context, index) {
                      return _cartItem(cart.items[index]);
                    },
                  ),
                ),
          bottomNavigationBar: cart == null || cart.isEmpty
              ? null
              : _footer(cart),
        );
      },
    );
  }

  Widget _emptyCart() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 28.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 75.r,
              color: colors.outline,
            ),
            SizedBox(height: 18.h),
            Text(
              'Your Bag is Empty',
              style: textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Explore items and add them to your shopping bag.',
              textAlign: TextAlign.center,
              style: textTheme.bodyMedium?.copyWith(
                color: colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  // Product Card
  Widget _cartItem(CartItemEntity item) {
    return GestureDetector(
      onTap: () {
        Navigator.pushNamed(
          context,
          AppRoutes.productDetailsRoute,
          arguments: item.productId,
        );
      },
      child: Container(
        height: 130.h,
        decoration: BoxDecoration(
          color: colors.surfaceContainer,
          borderRadius: BorderRadius.circular(16.r),
          border: Border.all(color: colors.outlineVariant),
        ),
        child: Stack(
          children: [
            Padding(
              padding: EdgeInsets.all(12.w),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(14.r),
                    child: Image.network(
                      item.imageCover,
                      width: 90.w,
                      height: double.infinity,
                      fit: BoxFit.cover,
                      errorBuilder: (_, _, _) => Container(
                        width: 90.w,
                        height: double.infinity,
                        color: colors.surfaceContainerHighest,
                        child: Icon(
                          Icons.image_not_supported_outlined,
                          color: colors.outline,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(width: 15.w),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        SizedBox(
                          width: 170.w,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 5.h),
                              Text(
                                item.brandName.toUpperCase(),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.labelSmall?.copyWith(
                                  color: colors.primary,
                                ),
                              ),
                              SizedBox(height: 5.h),
                              Text(
                                item.title,
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                                style: textTheme.titleSmall,
                              ),
                            ],
                          ),
                        ),
                        const Spacer(),
                        Row(
                          children: [
                            Text(
                              _money(item.totalPrice),
                              style: textTheme.bodyMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                            const Spacer(),
                            QuantitySelector(
                              quantity: item.count,
                              onChanged: (newQuantity) {
                                context.read<CartCubit>().updateQuantity(
                                  item.productId,
                                  newQuantity,
                                );
                              },
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(top: 10, right: 10, child: _removeButton(item)),
          ],
        ),
      ),
    );
  }

  Widget _removeButton(CartItemEntity item) {
    return GestureDetector(
      onTap: () => _confirmRemoveItemFromCart(item),
      child: Container(
        width: 35.w,
        height: 35.h,
        decoration: BoxDecoration(
          color: colors.surfaceContainerLow,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.close, size: 18.sp, color: colors.onSurface),
      ),
    );
  }

  // Order Summary
  Widget _footer(CartEntity cart) {
    return Container(
      padding: EdgeInsets.fromLTRB(20.w, 12.h, 20.w, 12.h),
      decoration: BoxDecoration(
        color: colors.surfaceContainer,
        border: Border(top: BorderSide(color: colors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            InkWell(
              onTap: () {
                setState(() {
                  isViewDetails = !isViewDetails;
                });
              },
              child: Padding(
                padding: EdgeInsets.symmetric(vertical: 8.h),
                child: Row(
                  children: [
                    Icon(
                      Icons.receipt_long_outlined,
                      size: 19.sp,
                      color: colors.primary,
                    ),
                    SizedBox(width: 8.w),
                    Text(
                      'Order Summary',
                      style: textTheme.labelLarge?.copyWith(
                        color: colors.primary,
                      ),
                    ),
                    Icon(
                      isViewDetails
                          ? Icons.keyboard_arrow_down
                          : Icons.keyboard_arrow_up,
                      color: colors.primary,
                      size: 20.sp,
                    ),
                    const Spacer(),
                    Text(
                      '${cart.numOfCartItems} Items',
                      style: textTheme.labelSmall?.copyWith(
                        color: colors.onSurfaceVariant,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 200),
              child: isViewDetails
                  ? Container(
                      width: double.infinity,
                      padding: EdgeInsets.all(14.w),
                      margin: EdgeInsets.only(bottom: 12.h),
                      decoration: BoxDecoration(
                        color: colors.surfaceContainerLow,
                        borderRadius: BorderRadius.circular(12.r),
                        border: Border.all(color: colors.outlineVariant),
                      ),
                      child: Column(
                        children: [
                          _summaryRow(
                            'Items Subtotal',
                            _money(cart.totalCartPrice),
                          ),
                          SizedBox(height: 10.h),
                          _summaryRow(
                            'Delivery',
                            'FREE',
                            valueColor: colors.primary,
                          ),
                          SizedBox(height: 10.h),
                          _summaryRow('VAT (14% Included)', 'EGP 0'),
                          SizedBox(height: 12.h),
                          Divider(height: 1, color: colors.outlineVariant),
                          SizedBox(height: 10.h),
                          Row(
                            children: [
                              Text(
                                'Accepted Payments',
                                style: textTheme.labelSmall?.copyWith(
                                  color: colors.onSurfaceVariant,
                                ),
                              ),
                              const Spacer(),
                              _paymentBadge('VISA'),
                              SizedBox(width: 6.w),
                              _paymentBadge('MC'),
                              SizedBox(width: 6.w),
                              _paymentBadge('COD'),
                            ],
                          ),
                        ],
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
            Row(
              children: [
                Text(
                  'Order Total',
                  style: textTheme.bodyMedium?.copyWith(
                    color: colors.onSurfaceVariant,
                  ),
                ),
                const Spacer(),
                Text(
                  _money(cart.totalCartPrice),
                  style: AppStyles.price.copyWith(
                    color: colors.primary,
                    fontSize: 18.sp,
                  ),
                ),
              ],
            ),
            SizedBox(height: 12.h),
            SizedBox(
              width: double.infinity,
              height: 50.h,
              child: ElevatedButton.icon(
                onPressed: null,
                icon: Icon(Icons.lock_outline, size: 17.sp),
                label: const Text('Proceed to Checkout'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: colors.primary,
                  foregroundColor: colors.onPrimary,
                  disabledBackgroundColor: colors.primary,
                  disabledForegroundColor: colors.onPrimary,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12.r),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _summaryRow(String title, String value, {Color? valueColor}) {
    return Row(
      children: [
        Text(
          title,
          style: textTheme.bodySmall?.copyWith(color: colors.onSurfaceVariant),
        ),
        const Spacer(),
        Text(
          value,
          style: textTheme.bodySmall?.copyWith(
            color: valueColor ?? colors.onSurface,
          ),
        ),
      ],
    );
  }

  Widget _paymentBadge(String label) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 9.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: colors.surface,
        borderRadius: BorderRadius.circular(5.r),
        border: Border.all(color: colors.outlineVariant),
      ),
      child: Text(
        label,
        style: textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  String _money(double amount) {
    final digits = amount.toStringAsFixed(0);
    final buffer = StringBuffer('EGP ');

    for (var i = 0; i < digits.length; i++) {
      if (i > 0 && (digits.length - i) % 3 == 0) {
        buffer.write(',');
      }
      buffer.write(digits[i]);
    }

    return buffer.toString();
  }
}
