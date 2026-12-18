import 'package:e_commerce_app/features/home/home_tab/ui/widgets/prime_product_card.dart';
import 'package:e_commerce_app/features/search/ui/cubit/search_cubit.dart';
import 'package:e_commerce_app/features/search/ui/cubit/search_state.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SearchResultsView extends StatelessWidget {
  const SearchResultsView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SearchCubit, SearchState>(
      builder: (context, state) {
        switch (state.status) {
          case SearchStatus.initial:
          case SearchStatus.loading:
            return const Center(child: CircularProgressIndicator());
          case SearchStatus.empty:
            return Center(
              child: Text(
                'No products found',
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                ),
              ),
            );

          case SearchStatus.failure:
            return Center(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 30.w),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.error_outline,
                      size: 40.sp,
                      color: Theme.of(context).colorScheme.error,
                    ),

                    SizedBox(height: 12.h),

                    Text(
                      'Something went wrong',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),

                    SizedBox(height: 8.h),

                    Text(
                      state.errorMessage ?? 'Please try again',
                      textAlign: TextAlign.center,
                      style: Theme.of(context).textTheme.bodySmall?.copyWith(
                        color: Theme.of(context).colorScheme.onSurfaceVariant,
                      ),
                    ),

                    SizedBox(height: 15.h),

                    TextButton(
                      onPressed: onRetry,
                      child: const Text('Try Again'),
                    ),
                  ],
                ),
              ),
            );

          case SearchStatus.success:
            return Expanded(
              child: GridView.builder(
                padding: EdgeInsets.fromLTRB(20.w, 15.h, 20.w, 50.h),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 2,
                  crossAxisSpacing: 12.w,
                  mainAxisSpacing: 15.h,
                  mainAxisExtent: 305.h,
                ),
                itemCount: state.products.length,
                itemBuilder: (context, index) {
                  return PrimeProductCard(product: state.products[index]);
                },
              ),
            );
        }
      },
    );
  }
}
