import 'package:e_commerce_app/core/utils/dialog_utils.dart';
import 'package:e_commerce_app/core/utils/flutter_toast.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'domain/entities/saved_product_entity.dart';
import 'ui/cubit/saved_cubit.dart';
import 'ui/cubit/saved_state.dart';
import 'ui/widgets/saved_product_card.dart';

class SavedTab extends StatefulWidget {
  const SavedTab({super.key});

  @override
  State<SavedTab> createState() => _SavedTabState();
}

class _SavedTabState extends State<SavedTab> {
  ColorScheme get _colors => Theme.of(context).colorScheme;
  TextTheme get _textTheme => Theme.of(context).textTheme;
  int _filter = 0; // 0: All, 1: In Bag, 2: Not in Bag

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<SavedCubit>().getWishlist();
    });
  }

  void _confirmRemoveItem(BuildContext context, SavedProductEntity item) {
    DialogUtils.showMessage(
      context: context,
      title: 'Remove Saved Item',
      message: 'Are you sure you want to remove "${item.title}" from your saved list?',
      posActionName: 'Remove',
      isDestructive: true,
      posAction: () {
        context.read<SavedCubit>().removeFromWishlist(item.id);
      },
      negActionName: 'Cancel',
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _colors.surface,
      body: Column(
        children: [
          _filterBar(),
          Expanded(
            child: BlocConsumer<SavedCubit, SavedState>(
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
                if (state is SavedLoadingState) {
                  return const Center(child: CircularProgressIndicator());
                }

                if (state is SavedErrorState && context.read<SavedCubit>().savedItems.isEmpty) {
                  return _errorWidget(state.message);
                }

                final cubit = context.read<SavedCubit>();
                final allItems = cubit.savedItems;

                if (allItems.isEmpty) {
                  return _emptyWidget();
                }

                final filteredItems = _applyFilter(allItems);

                if (filteredItems.isEmpty) {
                  return _noFilterResultsWidget();
                }

                return RefreshIndicator(
                  onRefresh: () => cubit.getWishlist(),
                  child: ListView.separated(
                    padding: EdgeInsets.fromLTRB(20.w, 16.h, 20.w, 20.h),
                    itemCount: filteredItems.length,
                    separatorBuilder: (context, index) => SizedBox(height: 14.h),
                    itemBuilder: (context, index) {
                      final item = filteredItems[index];
                      return SavedProductCard(
                        product: item,
                        onRemove: () => _confirmRemoveItem(context, item),
                        onToggleBag: () {
                          cubit.toggleInBag(item.id);
                          final msg = item.inBag ? 'Removed from Bag' : 'Added to Bag';
                          ToastMessage.toastMsg(
                            msg,
                            _colors.primary,
                            _colors.onPrimary,
                          );
                        },
                      );
                    },
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  List<SavedProductEntity> _applyFilter(List<SavedProductEntity> items) {
    switch (_filter) {
      case 1:
        return items.where((item) => item.inBag).toList();
      case 2:
        return items.where((item) => !item.inBag).toList();
      default:
        return items;
    }
  }

  Widget _filterBar() {
    final labels = ['All', 'In Bag', 'Not in Bag'];

    return Container(
      decoration: BoxDecoration(
        color: _colors.surfaceContainerLowest,
        border: Border(bottom: BorderSide(color: _colors.outlineVariant)),
      ),
      padding: EdgeInsets.fromLTRB(20.w, 4.h, 20.w, 12.h),
      child: Container(
        height: 45.h,
        padding: EdgeInsets.all(5.w),
        decoration: BoxDecoration(
          color: _colors.surfaceContainerLow,
          borderRadius: BorderRadius.circular(14.w),
          border: Border.all(color: _colors.outlineVariant),
        ),
        child: Row(
          children: [
            for (var i = 0; i < labels.length; i++)
              Expanded(
                child: GestureDetector(
                  onTap: () => setState(() => _filter = i),
                  child: Container(
                    alignment: Alignment.center,
                    decoration: i == _filter
                        ? BoxDecoration(
                            color: _colors.primary.withAlpha(40),
                            borderRadius: BorderRadius.circular(10.w),
                          )
                        : null,
                    child: Text(
                      labels[i],
                      style: i == _filter
                          ? _textTheme.labelSmall?.copyWith(
                              color: _colors.primary,
                              fontWeight: FontWeight.bold,
                            )
                          : _textTheme.labelSmall,
                    ),
                  ),
                ),
              ),
          ],
        ),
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

  Widget _noFilterResultsWidget() {
    return Center(
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: 24.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              Icons.filter_list_off_rounded,
              size: 64.r,
              color: _colors.outline,
            ),
            SizedBox(height: 12.h),
            Text(
              'No items match this filter',
              style: _textTheme.titleSmall?.copyWith(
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
            Icon(
              Icons.error_outline_rounded,
              size: 64.r,
              color: _colors.error,
            ),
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
              onPressed: () => context.read<SavedCubit>().getWishlist(),
              icon: const Icon(Icons.refresh_rounded),
              label: const Text('Retry'),
            ),
          ],
        ),
      ),
    );
  }
}
