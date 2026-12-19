import 'package:e_commerce_app/core/utils/dialog_utils.dart';
import 'package:e_commerce_app/core/utils/flutter_toast.dart';
import 'package:e_commerce_app/core/widgets/custom_app_bar.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'domain/entities/cart_entity.dart';
import 'domain/entities/cart_item_entity.dart';
import 'ui/cubit/cart_cubit.dart';
import 'ui/cubit/cart_state.dart';

class CartScreen extends StatefulWidget {
  const CartScreen({super.key});

  @override
  State<CartScreen> createState() => _CartScreenState();
}

class _CartScreenState extends State<CartScreen> {
  ColorScheme get _colors => Theme.of(context).colorScheme;
  TextTheme get _textTheme => Theme.of(context).textTheme;

  bool isViewDetails = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<CartCubit>().getCart();
    });
  }

  void _confirmRemoveItem(BuildContext context, CartItemEntity item) {
    DialogUtils.showMessage(
      context: context,
      title: 'Remove Item',
      message: 'Are you sure you want to remove "${item.title}" from your bag?',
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
    return Scaffold(
      appBar: CustomAppBar(title: 'Shopping Bag', isBagScreen: true),
      body: BlocConsumer<CartCubit, CartState>(
        listener: (context, state) {
          if (state is CartActionSuccessState) {
            ToastMessage.toastMsg(
              state.message,
              _colors.primary,
              _colors.onPrimary,
            );
          } else if (state is CartErrorState) {
            ToastMessage.toastMsg(
              state.message,
              _colors.error,
              _colors.onError,
            );
          }
        },
        builder: (context, state) {
          if (state is CartLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          final cubit = context.read<CartCubit>();
          final cart = cubit.cart;

          if (cart == null || cart.isEmpty) {
            return _emptyCartWidget();
          }

          return RefreshIndicator(
            onRefresh: () => cubit.getCart(),
            child: SingleChildScrollView(
              physics: const AlwaysScrollableScrollPhysics(),
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 16),
              child: _lineList(cart.items),
            ),
          );
        },
      ),
      bottomNavigationBar: BlocBuilder<CartCubit, CartState>(
        builder: (context, state) {
          final cart = context.read<CartCubit>().cart;
          if (cart == null || cart.isEmpty) return const SizedBox.shrink();
          return _footer(cart);
        },
      ),
    );
  }

  Widget _emptyCartWidget() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.shopping_bag_outlined,
              size: 80.r,
              color: _colors.outline,
            ),
            SizedBox(height: 16.h),
            Text(
              'Your Bag is Empty',
              style: _textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Explore items and add them to your shopping bag.',
              textAlign: TextAlign.center,
              style: _textTheme.bodyMedium?.copyWith(
                color: _colors.onSurfaceVariant,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _lineList(List<CartItemEntity> items) {
    return Column(
      children: [
        for (var i = 0; i < items.length; i++) ...[
          if (i > 0) const SizedBox(height: 10),
          _lineCard(items[i]),
        ],
      ],
    );
  }

  Widget _lineCard(CartItemEntity line) {
    return Container(
      height: 116.h,
      decoration: BoxDecoration(
        color: _colors.surfaceContainer,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(12),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(14.r),
                  child: Image.network(
                    line.imageCover,
                    width: 80.w,
                    height: 80.h,
                    fit: BoxFit.cover,
                    errorBuilder: (context, error, stackTrace) => Container(
                      width: 80.w,
                      height: 80.h,
                      color: _colors.surfaceContainerHighest,
                      child: Icon(Icons.broken_image, color: _colors.outline),
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: const EdgeInsets.only(top: 1),
                        child: Text(
                          line.brandName.toUpperCase(),
                          style: _textTheme.labelSmall?.copyWith(
                            color: _colors.primary,
                            fontWeight: FontWeight.w600,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      const SizedBox(height: 3),
                      Text(
                        line.title,
                        style: _textTheme.titleSmall,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      const Spacer(),
                      Row(
                        children: [
                          Text(
                            _money(line.totalPrice),
                            style: _textTheme.bodyMedium?.copyWith(
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                          const Spacer(),
                          _quantityStepper(line),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Positioned(top: 12, right: 12, child: _removeButton(line)),
        ],
      ),
    );
  }

  Widget _removeButton(CartItemEntity line) {
    return GestureDetector(
      onTap: () => _confirmRemoveItem(context, line),
      child: Container(
        width: 28.w,
        height: 28.h,
        decoration: BoxDecoration(
          color: _colors.surfaceContainerLow,
          shape: BoxShape.circle,
        ),
        child: Icon(Icons.close, size: 12.r, color: _colors.onSurface),
      ),
    );
  }

  Widget _quantityStepper(CartItemEntity line) {
    final cubit = context.read<CartCubit>();

    return Container(
      width: 84.w,
      height: 28.h,
      decoration: BoxDecoration(
        color: _colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(14.r),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: Row(
        children: [
          _stepButton(Icons.remove, () {
            cubit.updateQuantity(line.productId, line.count - 1);
          }),
          Expanded(
            child: Center(
              child: Text(
                '${line.count}',
                style: _textTheme.labelMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),
          _stepButton(Icons.add, () {
            cubit.updateQuantity(line.productId, line.count + 1);
          }),
        ],
      ),
    );
  }

  Widget _stepButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 28.w,
        height: 28.h,
        child: Icon(icon, size: 12.r, color: _colors.onSurface),
      ),
    );
  }

  Widget _summarySheet(CartEntity cart) {
    return Visibility(
      visible: isViewDetails,
      child: Container(
        color: _colors.surfaceContainer,
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 20.w),
        child: Column(
          children: [
            _promoPanel(),
            const SizedBox(height: 14),
            _paymentPanel(cart),
          ],
        ),
      ),
    );
  }

  Widget _panel({required Widget child, double? height, EdgeInsets? padding}) {
    return Container(
      height: height,
      padding: padding,
      decoration: BoxDecoration(
        color: _colors.surfaceContainerLow,
        borderRadius: BorderRadius.circular(16.r),
        border: Border.all(color: _colors.outlineVariant),
      ),
      child: child,
    );
  }

  Widget _promoPanel() {
    return _panel(
      height: 88.h,
      padding: const EdgeInsets.fromLTRB(13, 13, 13, 10),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _sectionLabel('PROMO CODE'),
          const SizedBox(height: 8),
          Expanded(
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    keyboardType: TextInputType.text,
                    style: _textTheme.bodyMedium,
                    decoration: InputDecoration(
                      hintText: 'e.g. PRIME10',
                      filled: true,
                      fillColor: _colors.surfaceContainerLow,
                      enabledBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(color: _colors.outlineVariant),
                      ),
                      focusedBorder: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(12),
                        borderSide: BorderSide(
                          color: _colors.primary,
                          width: 1.5,
                        ),
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 8),
                Container(
                  width: 67.w,
                  height: 40.h,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: _colors.primaryContainer,
                    borderRadius: BorderRadius.circular(14.r),
                  ),
                  child: Text(
                    'Apply',
                    style: _textTheme.labelMedium?.copyWith(
                      color: _colors.onPrimaryContainer,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return SizedBox(
      height: 15.h,
      child: Row(
        children: [
          Icon(Icons.local_offer_outlined, size: 15.r, color: _colors.primary),
          const SizedBox(width: 7),
          Text(
            label,
            style: _textTheme.labelSmall?.copyWith(
              color: _colors.onSurfaceVariant,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _paymentPanel(CartEntity cart) {
    return _panel(
      padding: const EdgeInsets.fromLTRB(13, 15, 13, 13),
      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Payment Details', style: _textTheme.titleSmall),
              const Spacer(),
              Padding(
                padding: const EdgeInsets.only(top: 2),
                child: Text(
                  '${cart.numOfCartItems} ITEMS',
                  style: _textTheme.labelSmall?.copyWith(
                    color: _colors.onSurfaceVariant,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 9),
          _hairline(),
          const SizedBox(height: 12),
          _infoRow('Items Subtotal', _money(cart.totalCartPrice)),
          const SizedBox(height: 9),
          _infoRow('Delivery', 'FREE', color: _colors.primary),
          const SizedBox(height: 9),
          _infoRow('VAT (14% Included)', 'EGP 0'),
          const SizedBox(height: 12),
          _hairline(),
          const SizedBox(height: 7),
          Row(
            children: [
              Text(
                'ACCEPTED',
                style: _textTheme.labelSmall?.copyWith(
                  color: _colors.onSurfaceVariant,
                ),
              ),
              const Spacer(),
              _paymentBadge('VISA'),
              const SizedBox(width: 6),
              _paymentBadge('MC'),
              const SizedBox(width: 6),
              _paymentBadge('COD'),
            ],
          ),
        ],
      ),
    );
  }

  Widget _hairline() {
    return Container(height: 1, color: _colors.outlineVariant);
  }

  Widget _infoRow(String label, String value, {Color? color}) {
    return Row(
      children: [
        Text(
          label,
          style: _textTheme.bodySmall?.copyWith(
            color: _colors.onSurfaceVariant,
          ),
        ),
        const Spacer(),
        Text(
          value,
          style: _textTheme.bodySmall?.copyWith(
            color: color ?? _colors.onSurface,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }

  Widget _paymentBadge(String label) {
    return Container(
      height: 22.h,
      padding: const EdgeInsets.symmetric(horizontal: 10),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        borderRadius: BorderRadius.circular(6.r),
      ),
      child: Text(
        label,
        style: _textTheme.labelSmall?.copyWith(fontWeight: FontWeight.w700),
      ),
    );
  }

  Widget _footer(CartEntity cart) {
    return Container(
      decoration: BoxDecoration(
        color: _colors.surfaceContainer,
        border: Border(top: BorderSide(color: _colors.outlineVariant)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _summarySheet(cart),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 20.w),
              child: Row(
                children: [_promoDetailsLink(), const Spacer(), _orderTotal(cart)],
              ),
            ),
            const SizedBox(height: 14),
            _checkoutButton(),
          ],
        ),
      ),
    );
  }

  Widget _promoDetailsLink() {
    return Row(
      children: [
        Container(
          width: 32.w,
          height: 32.h,
          decoration: BoxDecoration(
            color: _colors.surfaceContainerLow,
            shape: BoxShape.circle,
            border: Border.all(color: _colors.outlineVariant),
          ),
          child: Icon(
            Icons.local_offer_outlined,
            size: 14.r,
            color: _colors.primary,
          ),
        ),
        const SizedBox(width: 8),
        TextButton(
          onPressed: () {
            setState(() {
              isViewDetails = !isViewDetails;
            });
          },
          child: Row(
            children: [
              Text(
                'Promo & Details',
                style: _textTheme.labelMedium?.copyWith(color: _colors.primary),
              ),
              SizedBox(width: 5.w),
              Icon(
                isViewDetails
                    ? Icons.keyboard_arrow_down
                    : Icons.keyboard_arrow_up,
                size: 14.r,
                color: _colors.primary,
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _orderTotal(CartEntity cart) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        Text(
          'ORDER TOTAL',
          style: _textTheme.labelSmall?.copyWith(
            color: _colors.onSurfaceVariant,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          _money(cart.totalCartPrice),
          style: _textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
        ),
      ],
    );
  }

  Widget _checkoutButton() {
    return Container(
      height: 48.h,
      margin: EdgeInsets.fromLTRB(20.w, 0, 20.w, 10.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: _colors.primary,
        borderRadius: BorderRadius.circular(12.r),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(Icons.lock_outline, size: 15.r, color: _colors.onPrimary),
          const SizedBox(width: 8),
          Text(
            'Proceed to Checkout',
            style: _textTheme.labelLarge?.copyWith(color: _colors.onPrimary),
          ),
        ],
      ),
    );
  }

  static String _money(double amount) {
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
