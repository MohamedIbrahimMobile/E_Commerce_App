import '../../domain/entities/cart_entity.dart';

abstract class CartState {
  const CartState();
}

class CartInitialState extends CartState {
  const CartInitialState();
}

class CartLoadingState extends CartState {
  const CartLoadingState();
}

class CartSuccessState extends CartState {
  final CartEntity cart;

  const CartSuccessState(this.cart);
}

class CartActionSuccessState extends CartState {
  final String message;
  final CartEntity cart;

  const CartActionSuccessState(this.message, this.cart);
}

class CartErrorState extends CartState {
  final String message;

  const CartErrorState(this.message);
}
