import 'dart:math';

import 'package:e_commerce_app/features/home/home_tab/domain/use_cases/get_home_products_use_case.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  final GetHomeProductsUseCase getHomeProductsUseCase;

  HomeCubit(this.getHomeProductsUseCase) : super(const HomeState());

  Future<void> getHomeProducts() async {
    emit(const HomeState(status: HomeStatus.loading));

    try {
      final products = await getHomeProductsUseCase();

      emit(HomeState(status: HomeStatus.success, products: products));

      updateRandomOffers();
    } catch (e) {
      emit(HomeState(status: HomeStatus.failure, errorMessage: e.toString()));
    }
  }

  void updateRandomOffers() {
    final offers = [...state.specialOffers]..shuffle(Random());

    emit(
      HomeState(
        status: state.status,
        products: state.products,
        randomOffers: offers.take(2).toList(),
        errorMessage: state.errorMessage,
      ),
    );
  }
}
