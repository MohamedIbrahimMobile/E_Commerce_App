import 'dart:async';
import 'package:e_commerce_app/core/utils/app_colors.dart';
import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class PrimeBanner extends StatefulWidget {
  final List<HomeProductEntity> products;

  const PrimeBanner({super.key, required this.products});

  @override
  State<PrimeBanner> createState() => _PrimeBannerState();
}

class _PrimeBannerState extends State<PrimeBanner> {
  ColorScheme get _color => Theme.of(context).colorScheme;
  TextTheme get _textTheme => Theme.of(context).textTheme;
  bool get _isDark => Theme.of(context).brightness == Brightness.dark;

  late final PageController _pageController;
  Timer? _timer;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _pageController = PageController();
    _startAutoSlide();
  }

  void _startAutoSlide() {
    _timer?.cancel();

    if (widget.products.length < 2) return;

    _timer = Timer.periodic(const Duration(seconds: 4), (_) {
      if (!_pageController.hasClients) return;

      _pageController.nextPage(
        duration: const Duration(milliseconds: 600),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void didUpdateWidget(covariant PrimeBanner oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.products.length != widget.products.length) {
      _currentIndex = 0;

      if (_pageController.hasClients) {
        _pageController.jumpToPage(0);
      }

      _startAutoSlide();
    }
  }

  @override
  void dispose() {
    _timer?.cancel();
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.products.isEmpty) {
      return const SizedBox.shrink();
    }

    return Container(
      height: 210.h,
      width: double.infinity,
      margin: EdgeInsets.symmetric(horizontal: 20.w),
      clipBehavior: Clip.antiAlias,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(16.r)),
      child: Stack(
        fit: StackFit.expand,
        children: [
          PageView.builder(
            controller: _pageController,
            itemCount: null,
            onPageChanged: (index) {
              setState(() {
                _currentIndex = index % widget.products.length;
              });
            },
            itemBuilder: (context, index) {
              final product = widget.products[index % widget.products.length];

              return Image.network(
                product.imageCover,
                fit: BoxFit.cover,
                errorBuilder: (_, _, _) => Image.asset(
                  'assets/images/prime_banner.png',
                  fit: BoxFit.cover,
                ),
              );
            },
          ),

          Positioned.fill(
            child: DecoratedBox(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.centerLeft,
                  end: Alignment.centerRight,
                  colors: [
                    Colors.black.withAlpha(190),
                    Colors.black.withAlpha(160),
                    Colors.black.withAlpha(30),
                  ],
                  stops: const [0.3, 0.5, 1.0],
                ),
              ),
            ),
          ),

          Positioned(
            left: 16.w,
            top: 17.w,
            child: _Chip(
              text: widget.products[_currentIndex].hasDiscount
                  ? '${widget.products[_currentIndex].discountPercentage.toStringAsFixed(0)}% OFF'
                  : 'FEATURED PRODUCT',
              background: _color.primary,
              textColor: _color.onPrimary,
            ),
          ),

          Positioned(
            right: 16.w,
            top: 17.w,
            child: _Chip(
              text: 'NEW DROP',
              background: AppColors.surfaceLowest.withAlpha(_isDark ? 140 : 70),
            ),
          ),

          Positioned(
            left: 16.w,
            bottom: 75.h,
            child: SizedBox(
              width: 210.w,
              child: Text(
                widget.products[_currentIndex].title,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _textTheme.headlineLarge?.copyWith(color: Colors.white),
              ),
            ),
          ),

          Positioned(
            left: 18.w,
            bottom: 50.h,
            child: SizedBox(
              width: 210.w,
              child: Text(
                widget.products[_currentIndex].brandName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: _textTheme.bodySmall?.copyWith(
                  color: _isDark
                      ? _color.onSurfaceVariant
                      : _color.surfaceContainerLow,
                ),
              ),
            ),
          ),

          Positioned(
            right: 16.w,
            bottom: 30.w,
            child: ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: _isDark ? _color.primary : _color.surface,
                padding: EdgeInsets.symmetric(horizontal: 15.w),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    'Shop Now',
                    style: _textTheme.labelSmall?.copyWith(
                      color: _isDark ? _color.onPrimary : _color.onSurface,
                    ),
                  ),
                  SizedBox(width: 6.w),
                  Icon(
                    Icons.arrow_forward,
                    size: 16.sp,
                    color: _isDark ? _color.onPrimary : _color.onSurface,
                  ),
                ],
              ),
            ),
          ),

          Positioned(
            left: 170.w,
            bottom: 15.h,
            child: Row(
              children: List.generate(
                widget.products.length,
                (index) => Row(
                  children: [
                    if (index != 0) SizedBox(width: 6.w),
                    AnimatedContainer(
                      duration: const Duration(milliseconds: 250),
                      width: _currentIndex == index ? 24.w : 6.w,
                      height: 6.h,
                      decoration: BoxDecoration(
                        color: _currentIndex == index
                            ? _color.primary
                            : AppColors.darkMuted,
                        borderRadius: BorderRadius.circular(50.r),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  final String text;
  final Color background;
  final Color textColor;

  const _Chip({
    required this.text,
    required this.background,
    this.textColor = Colors.white,
  });

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(5.r),
      ),
      child: Text(
        text,
        style: textTheme.titleLarge?.copyWith(color: textColor),
      ),
    );
  }
}
