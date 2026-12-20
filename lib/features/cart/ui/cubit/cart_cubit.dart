import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/cart_entity.dart';
import '../../domain/use_cases/add_to_cart_use_case.dart';
import '../../domain/use_cases/clear_cart_use_case.dart';
import '../../domain/use_cases/get_cart_use_case.dart';
import '../../domain/use_cases/remove_from_cart_use_case.dart';
import '../../domain/use_cases/update_cart_quantity_use_case.dart';
import 'cart_state.dart';

class CartCubit extends Cubit<CartState> {
  final GetCartUseCase _getCartUseCase;
  final AddToCartUseCase _addToCartUseCase;
  final UpdateCartQuantityUseCase _updateCartQuantityUseCase;
  final RemoveFromCartUseCase _removeFromCartUseCase;
  final ClearCartUseCase _clearCartUseCase;

  CartEntity? _cart;

  CartCubit({
    required GetCartUseCase getCartUseCase,
    required AddToCartUseCase addToCartUseCase,
    required UpdateCartQuantityUseCase updateCartQuantityUseCase,
    required RemoveFromCartUseCase removeFromCartUseCase,
    required ClearCartUseCase clearCartUseCase,
  }) : _getCartUseCase = getCartUseCase,
       _addToCartUseCase = addToCartUseCase,
       _updateCartQuantityUseCase = updateCartQuantityUseCase,
       _removeFromCartUseCase = removeFromCartUseCase,
       _clearCartUseCase = clearCartUseCase,
       super(const CartInitialState());

  CartEntity? get cart => _cart;
  int get itemCount => _cart?.numOfCartItems ?? 0;

  bool isInCart(String productId) {
    if (_cart == null) return false;
    return _cart!.items.any((item) => item.productId == productId);
  }

  Future<void> getCart() async {
    emit(const CartLoadingState());
    try {
      _cart = await _getCartUseCase();
      emit(CartSuccessState(_cart!));
    } catch (e) {
      emit(CartErrorState(e.toString()));
    }
  }

  Future<void> addToCart(String productId, {int quantity = 1}) async {
    if (quantity < 1) return;

    try {
      final index =
          _cart?.items.indexWhere((item) => item.productId == productId) ?? -1;

      if (index != -1) {
        // Product already exists in cart.
        final currentCount = _cart!.items[index].count;

        _cart = await _updateCartQuantityUseCase(
          productId,
          currentCount + quantity,
        );
      } else {
        // Add new product.
        await _addToCartUseCase(productId);

        // Set selected quantity if greater than one.
        if (quantity > 1) {
          _cart = await _updateCartQuantityUseCase(productId, quantity);
        }
      }

      // Refresh cart to get complete product details.
      _cart = await _getCartUseCase();

      emit(CartActionSuccessState('Added to Bag', _cart!));
    } catch (e) {
      emit(CartErrorState(e.toString()));
    }
  }

  Future<void> updateQuantity(String productId, int count) async {
    if (count < 1) return;

    try {
      _cart = await _updateCartQuantityUseCase(productId, count);
      emit(CartSuccessState(_cart!));
    } catch (e) {
      emit(CartErrorState(e.toString()));
    }
  }

  Future<void> removeFromCart(String productId) async {
    try {
      _cart = await _removeFromCartUseCase(productId);
      emit(CartActionSuccessState('Item removed from Bag', _cart!));
    } catch (e) {
      emit(CartErrorState(e.toString()));
    }
  }

  Future<void> clearCart() async {
    try {
      await _clearCartUseCase();
      _cart = const CartEntity(cartId: '', items: [], totalCartPrice: 0.0);
      emit(CartActionSuccessState('Bag cleared', _cart!));
    } catch (e) {
      emit(CartErrorState(e.toString()));
    }
  }

  void resetCart() {
    _cart = null;
    emit(const CartInitialState());
  }
}
