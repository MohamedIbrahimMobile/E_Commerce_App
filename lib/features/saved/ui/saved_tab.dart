import 'package:e_commerce_app/core/utils/dialog_utils.dart';
import 'package:e_commerce_app/core/utils/flutter_toast.dart';
import 'package:e_commerce_app/core/widgets/prime_product_card.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'cubit/saved_cubit.dart';
import 'cubit/saved_state.dart';

class SavedTab extends StatefulWidget {
  const SavedTab({super.key});

  @override
  State<SavedTab> createState() => _SavedTabState();
}

class _SavedTabState extends State<SavedTab> {
  ColorScheme get _colors => Theme.of(context).colorScheme;
  TextTheme get _textTheme => Theme.of(context).textTheme;

  @override
  void initState() {
    super.initState();
    context.read<SavedCubit>().getWishlist();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _colors.surface,
      body: BlocConsumer<SavedCubit, SavedState>(
        listener: (context, state) {
          if (state is SavedActionSuccessState) {
            ToastMessage.toastMsg(
              state.message,
              _colors.primary,
              _colors.onPrimary,
            );
          } else if (state is SavedErrorState) {
            ToastMessage.toastMsg(
              state.message,
              _colors.error,
              _colors.onError,
            );

            DialogUtils.showMessage(
              context: context,
              title: 'Error',
              message: state.message,
              posActionName: 'OK',
            );
          }
        },
        builder: (context, state) {
          final cubit = context.read<SavedCubit>();

          if (state is SavedLoadingState) {
            return const Center(child: CircularProgressIndicator());
          }

          if (state is SavedErrorState && cubit.savedItems.isEmpty) {
            return _errorWidget(state.message);
          }

          final items = cubit.savedItems;

          if (items.isEmpty) {
            return _emptyWidget();
          }

          return GridView.builder(
            padding: EdgeInsets.fromLTRB(20.w, 20.h, 20.w, 50.h),
            itemCount: items.length,
            gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: 2,
              crossAxisSpacing: 12.w,
              mainAxisSpacing: 15.h,
              mainAxisExtent: 305.h,
            ),
            itemBuilder: (context, index) {
              return PrimeProductCard(product: items[index]);
            },
          );
        },
      ),
    );
  }

  Widget _emptyWidget() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.favorite_border_rounded,
              size: 80.r,
              color: _colors.outline,
            ),
            SizedBox(height: 16.h),
            Text(
              'No Saved Items Yet',
              style: _textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              'Explore items and save your favorites to view them later here.',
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

  Widget _errorWidget(String message) {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.error_outline_rounded, size: 64.r, color: _colors.error),
            SizedBox(height: 16.h),
            Text(
              'Failed to load saved items',
              style: _textTheme.titleMedium?.copyWith(
                color: _colors.error,
                fontWeight: FontWeight.bold,
              ),
            ),
            SizedBox(height: 8.h),
            Text(
              message,
              textAlign: TextAlign.center,
              style: _textTheme.bodySmall?.copyWith(
                color: _colors.onSurfaceVariant,
              ),
            ),
            SizedBox(height: 16.h),
            ElevatedButton.icon(
              onPressed: () {
                context.read<SavedCubit>().getWishlist();
              },
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
