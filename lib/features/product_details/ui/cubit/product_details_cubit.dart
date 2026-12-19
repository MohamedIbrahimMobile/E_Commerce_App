import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/get_product_details_use_case.dart';
import 'product_details_state.dart';

class ProductDetailsCubit extends Cubit<ProductDetailsState> {
  final GetProductDetailsUseCase getProductDetailsUseCase;

  ProductDetailsCubit({required this.getProductDetailsUseCase})
    : super(const ProductDetailsState());

  Future<void> getProductDetails(String productId) async {
    emit(
      state.copyWith(status: ProductDetailsStatus.loading, clearMessage: true),
    );

    try {
      final product = await getProductDetailsUseCase(productId);

      emit(
        state.copyWith(status: ProductDetailsStatus.success, product: product),
      );
    } catch (error) {
      emit(
        state.copyWith(
          status: ProductDetailsStatus.failure,
          message: error.toString(),
        ),
      );
    }
  }
}
