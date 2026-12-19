import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/add_to_wishlist_use_case.dart';
import '../../domain/use_cases/get_wishlist_use_case.dart';
import '../../domain/use_cases/remove_from_wishlist_use_case.dart';
import 'saved_state.dart';

class SavedCubit extends Cubit<SavedState> {
  final GetWishlistUseCase _getWishlistUseCase;
  final AddToWishlistUseCase _addToWishlistUseCase;
  final RemoveFromWishlistUseCase _removeFromWishlistUseCase;

  List<HomeProductEntity> _savedItems = [];
  final Set<String> _wishlistIds = {};

  SavedCubit({
    required GetWishlistUseCase getWishlistUseCase,
    required AddToWishlistUseCase addToWishlistUseCase,
    required RemoveFromWishlistUseCase removeFromWishlistUseCase,
  }) : _getWishlistUseCase = getWishlistUseCase,
       _addToWishlistUseCase = addToWishlistUseCase,
       _removeFromWishlistUseCase = removeFromWishlistUseCase,
       super(const SavedInitialState());

  List<HomeProductEntity> get savedItems => List.unmodifiable(_savedItems);

  Set<String> get wishlistIds => Set.unmodifiable(_wishlistIds);

  bool isSaved(String productId) => _wishlistIds.contains(productId);

  Future<void> getWishlist() async {
    emit(const SavedLoadingState());

    try {
      final items = await _getWishlistUseCase();

      print('Saved Items Length: ${items.length}');

      _savedItems = items;
      _wishlistIds
        ..clear()
        ..addAll(items.map((item) => item.id));

      emit(SavedSuccessState(_savedItems));
    } catch (e) {
      emit(SavedErrorState(e.toString()));
    }
  }

  Future<void> addToWishlist(String productId) async {
    _wishlistIds.add(productId);

    try {
      await _addToWishlistUseCase(productId);

      final items = await _getWishlistUseCase();

      _savedItems = items;
      _wishlistIds
        ..clear()
        ..addAll(items.map((item) => item.id));

      emit(SavedActionSuccessState('Added to Saved', _savedItems));
    } catch (e) {
      _wishlistIds.remove(productId);
      emit(SavedErrorState(e.toString()));
    }
  }

  Future<void> removeFromWishlist(String productId) async {
    _wishlistIds.remove(productId);
    _savedItems.removeWhere((item) => item.id == productId);

    emit(SavedActionSuccessState('Removed from Saved', List.from(_savedItems)));

    try {
      await _removeFromWishlistUseCase(productId);
    } catch (e) {
      await getWishlist();
      emit(SavedErrorState(e.toString()));
    }
  }
}
