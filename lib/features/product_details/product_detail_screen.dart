import 'package:e_commerce_app/core/utils/app_styles.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_cubit.dart';
import 'package:e_commerce_app/features/cart/ui/cubit/cart_state.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_cubit.dart';
import 'package:e_commerce_app/features/saved/ui/cubit/saved_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

/// Product detail screen of the Prime design (Figma 4-4830).
class ProductDetailScreen extends StatefulWidget {
  const ProductDetailScreen({super.key});

  @override
  State<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends State<ProductDetailScreen> {
  ColorScheme get _colors => Theme.of(context).colorScheme;

  TextTheme get _textTheme => Theme.of(context).textTheme;

  static const _thumbs = ['', '', '', ''];

  static const _sizes = [40, 41, 42, 43, 44];

  static const _productColors = [
    (Color(0xFF1843B8), 'Terracotta/White'),
    (Color(0xFF111318), 'Obsidian'),
    (Color(0xFFD8DCE3), 'Cloud Grey'),
  ];

  int _thumb = 0;
  int _size = 42;
  int _color = 0;
  int _qty = 1;
  bool _descriptionOpen = true;
  bool _shippingOpen = false;

  TextStyle _headingStyle(
    double size, {
    FontWeight weight = FontWeight.w700,
    Color? color,
  }) {
    return _textTheme.titleMedium!.copyWith(
      fontSize: size.sp,
      fontWeight: weight,
      color: color ?? _colors.onSurface,
    );
  }

  TextStyle _bodyStyle(
    double size, {
    FontWeight weight = FontWeight.w400,
    Color? color,
    double? height,
  }) {
    return _textTheme.bodyMedium!.copyWith(
      fontSize: size.sp,
      fontWeight: weight,
      color: color ?? _colors.onSurface,
      height: height,
    );
  }

  TextStyle _monoStyle(
    double size, {
    FontWeight weight = FontWeight.w600,
    Color? color,
    double? spacing,
  }) {
    return AppStyles.price.copyWith(
      fontSize: size.sp,
      fontWeight: weight,
      color: color ?? _colors.onSurface,
      letterSpacing: spacing,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: EdgeInsets.fromLTRB(20.w, 16.w, 20.w, 28.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  _hero(),
                  SizedBox(height: 10.w),
                  _thumbnailRow(),
                  SizedBox(height: 21.w),
                  _brandRow(),
                  SizedBox(height: 11.w),
                  Text(
                    'Court Low 01',
                    style: _headingStyle(20, weight: FontWeight.w600),
                  ),
                  SizedBox(height: 14.w),
                  _priceRow(),
                  SizedBox(height: 18.w),
                  _divider(),
                  SizedBox(height: 22.w),
                  _colorSection(),
                  SizedBox(height: 20.w),
                  _sizeSection(),
                  SizedBox(height: 19.w),
                  _divider(),
                  SizedBox(height: 16.w),
                  _accordion('Description & Craft', _descriptionOpen, () {
                    setState(() => _descriptionOpen = !_descriptionOpen);
                  }),
                  if (_descriptionOpen) ...[
                    SizedBox(height: 16.w),
                    Text(
                      'Full-grain tumbled leather upper paired with a cushioned '
                      'cupsole for all-day urban wear. Finished with tonal '
                      'stitching and breathable textile lining.',
                      style: _bodyStyle(
                        11.7,
                        color: _colors.onSurfaceVariant,
                        height: 1.6,
                      ),
                    ),
                  ],
                  SizedBox(height: 14.w),
                  _divider(),
                  SizedBox(height: 16.w),
                  _accordion('Shipping & Returns', _shippingOpen, () {
                    setState(() => _shippingOpen = !_shippingOpen);
                  }),
                  SizedBox(height: 14.w),
                  _divider(),
                ],
              ),
            ),
          ),
        ],
      ),
      bottomNavigationBar: _bottomBar(),
    );
  }

  Widget _hero() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(18.w),
      child: AspectRatio(
        aspectRatio: 1,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('', fit: BoxFit.cover),
            Positioned(
              left: 13.w,
              top: 13.w,
              child: Container(
                height: 20.w,
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: _colors.primary,
                  borderRadius: BorderRadius.circular(6.w),
                ),
                child: Text(
                  '-20%',
                  style: _monoStyle(
                    11.5,
                    color: _colors.onPrimary,
                    weight: FontWeight.w700,
                  ),
                ),
              ),
            ),
            Positioned(
              right: 13.w,
              top: 13.w,
              child: BlocBuilder<SavedCubit, SavedState>(
                builder: (context, state) {
                  final savedCubit = context.watch<SavedCubit>();
                  // Dummy product ID for detail demo or dynamic product id
                  const productId = 'demo_product_id';
                  final isSaved = savedCubit.isSaved(productId);

                  return GestureDetector(
                    onTap: () {
                      if (isSaved) {
                        savedCubit.removeFromWishlist(productId);
                      } else {
                        savedCubit.addToWishlist(productId);
                      }
                    },
                    child: Container(
                      width: 36.w,
                      height: 36.w,
                      decoration: BoxDecoration(
                        color: _colors.surfaceContainerLowest,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isSaved ? Icons.favorite_rounded : Icons.favorite_border,
                        size: 18.w,
                        color: isSaved ? Colors.red : _colors.onSurface,
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _thumbnailRow() {
    return Row(
      children: [
        for (var i = 0; i < _thumbs.length; i++) ...[
          if (i > 0) SizedBox(width: 7.w),
          Expanded(
            child: GestureDetector(
              onTap: () => setState(() => _thumb = i),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12.w),
                  border: Border.all(
                    color: i == _thumb
                        ? _colors.primary
                        : _colors.outlineVariant,
                    width: i == _thumb ? 2.w : 1.w,
                  ),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(10.w),
                  child: AspectRatio(
                    aspectRatio: 1,
                    child: Image.asset(_thumbs[i], fit: BoxFit.cover),
                  ),
                ),
              ),
            ),
          ),
        ],
      ],
    );
  }

  Widget _brandRow() {
    return Row(
      children: [
        Text(
          'NIKE',
          style: _monoStyle(12, color: _colors.onSurfaceVariant, spacing: 1.4),
        ),
        SizedBox(width: 5.w),
        Icon(Icons.verified, size: 13.w, color: _colors.primary),
        const Spacer(),
        Icon(Icons.star, size: 13.w, color: Colors.amber),
        SizedBox(width: 3.w),
        Text(
          '4.8 (124)',
          style: _monoStyle(12, color: _colors.onSurfaceVariant),
        ),
      ],
    );
  }

  Widget _priceRow() {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          'EGP 2,800',
          style: _monoStyle(19, weight: FontWeight.w600, spacing: 0.7),
        ),
        SizedBox(width: 11.w),
        Text(
          'EGP 3,500',
          style: _monoStyle(
            12,
            color: _colors.onSurfaceVariant,
          ).copyWith(decoration: TextDecoration.lineThrough),
        ),
        const Spacer(),
        Text(
          'IN STOCK',
          style: _monoStyle(
            11.5,
            color: _colors.primary,
            weight: FontWeight.w700,
            spacing: 0.8,
          ),
        ),
      ],
    );
  }

  Widget _colorSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'COLOR',
              style: _monoStyle(
                11.5,
                color: _colors.onSurfaceVariant,
                spacing: 1.2,
              ),
            ),
            const Spacer(),
            Text(
              _productColors[_color].$2,
              style: _bodyStyle(12.5, color: _colors.onSurface),
            ),
          ],
        ),
        SizedBox(height: 9.w),
        Row(
          children: [
            for (var i = 0; i < _productColors.length; i++) ...[
              if (i > 0) SizedBox(width: 11.w),
              GestureDetector(
                onTap: () => setState(() => _color = i),
                child: Container(
                  width: 32.w,
                  height: 32.w,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: i == _color
                          ? _colors.primary
                          : _colors.outlineVariant,
                      width: 2.w,
                    ),
                  ),
                  padding: EdgeInsets.all(3.w),
                  child: Container(
                    decoration: BoxDecoration(
                      color: _productColors[i].$1,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _sizeSection() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Text(
              'SELECT SIZE',
              style: _monoStyle(
                11.5,
                color: _colors.onSurfaceVariant,
                spacing: 0.8,
              ),
            ),
            const Spacer(),
            Text(
              'Size Guide',
              style: _bodyStyle(
                11.5,
                color: _colors.primary,
                weight: FontWeight.w600,
              ).copyWith(decoration: TextDecoration.underline),
            ),
          ],
        ),
        SizedBox(height: 8.w),
        Row(
          children: [
            for (var i = 0; i < _sizes.length; i++) ...[
              if (i > 0) SizedBox(width: 5.w),
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _size = _sizes[i]),
                  child: Container(
                    height: 35.w,
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: _sizes[i] == _size
                          ? _colors.primary
                          : _colors.surfaceContainerLowest,
                      borderRadius: BorderRadius.circular(10.w),
                      border: Border.all(
                        color: _sizes[i] == _size
                            ? _colors.primary
                            : _colors.outlineVariant,
                      ),
                    ),
                    child: Text(
                      '${_sizes[i]}',
                      style: _monoStyle(
                        13,
                        color: _sizes[i] == _size
                            ? _colors.onPrimary
                            : _colors.onSurface,
                      ),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ],
    );
  }

  Widget _accordion(String label, bool open, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Row(
        children: [
          Text(label, style: _bodyStyle(13.5, weight: FontWeight.w600)),
          const Spacer(),
          Icon(
            open ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
            size: 14.w,
            color: _colors.onSurface,
          ),
        ],
      ),
    );
  }

  Widget _divider() {
    return Container(height: 1.w, color: _colors.outlineVariant);
  }

  Widget _bottomBar() {
    return Container(
      decoration: BoxDecoration(
        color: _colors.surfaceContainerLowest,
        border: Border(top: BorderSide(color: _colors.outlineVariant)),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 12.w, 20.w, 11.w),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            Container(
              width: 101.w,
              height: 49.w,
              decoration: BoxDecoration(
                color: _colors.surfaceContainerLow,
                borderRadius: BorderRadius.circular(14.w),
              ),
              child: Row(
                children: [
                  _qtyButton(Icons.remove, () {
                    if (_qty > 1) {
                      setState(() => _qty--);
                    }
                  }),
                  Expanded(
                    child: Center(
                      child: Text(
                        '$_qty',
                        style: _bodyStyle(14, weight: FontWeight.w600),
                      ),
                    ),
                  ),
                  _qtyButton(Icons.add, () => setState(() => _qty++)),
                ],
              ),
            ),
            SizedBox(width: 12.w),
            Expanded(
              child: BlocBuilder<CartCubit, CartState>(
                builder: (context, state) {
                  const demoProductId = 'demo_product_id';
                  final cartCubit = context.watch<CartCubit>();
                  final inCart = cartCubit.isInCart(demoProductId);

                  return GestureDetector(
                    onTap: () {
                      if (inCart) {
                        cartCubit.removeFromCart(demoProductId);
                      } else {
                        cartCubit.addToCart(demoProductId);
                      }
                    },
                    child: Container(
                      height: 49.w,
                      decoration: BoxDecoration(
                        color: inCart ? _colors.primaryContainer : _colors.primary,
                        borderRadius: BorderRadius.circular(14.w),
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(
                            inCart ? Icons.check_circle_outline : Icons.shopping_bag_outlined,
                            size: 16.w,
                            color: inCart ? _colors.onPrimaryContainer : _colors.onPrimary,
                          ),
                          SizedBox(width: 7.w),
                          Text(
                            inCart ? 'In Bag · EGP 2,800' : 'Add to Bag · EGP 2,800',
                            style: _bodyStyle(
                              12,
                              weight: FontWeight.w600,
                              color: inCart ? _colors.onPrimaryContainer : _colors.onPrimary,
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _qtyButton(IconData icon, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: SizedBox(
        width: 39.w,
        height: 49.w,
        child: Icon(icon, size: 14.w, color: _colors.onSurface),
      ),
    );
  }
}
