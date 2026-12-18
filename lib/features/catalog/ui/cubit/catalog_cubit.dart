import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/use_cases/get_catalog_products_use_case.dart';
import 'catalog_state.dart';

class CatalogCubit extends Cubit<CatalogState> {
  final GetCatalogProductsUseCase getCatalogProductsUseCase;

  CatalogCubit(this.getCatalogProductsUseCase) : super(const CatalogState());

  Future<void> getProducts({required String id, required String type}) async {
    emit(const CatalogState(status: CatalogStatus.loading));

    try {
      final result = await getCatalogProductsUseCase(
        id: id,
        type: type,
        page: 1,
      );

      emit(
        CatalogState(
          status: CatalogStatus.success,
          products: result.products,
          currentPage: 1,
          totalPages: result.totalPages,
        ),
      );
    } catch (e) {
      emit(
        CatalogState(status: CatalogStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  Future<void> loadMore({required String id, required String type}) async {
    if (state.isLoadingMore ||
        state.status != CatalogStatus.success ||
        !state.hasMore) {
      return;
    }

    emit(state.copyWith(isLoadingMore: true));

    try {
      final nextPage = state.currentPage + 1;

      final result = await getCatalogProductsUseCase(
        id: id,
        type: type,
        page: nextPage,
      );

      emit(
        state.copyWith(
          products: [...state.products, ...result.products],
          currentPage: nextPage,
          totalPages: result.totalPages,
          isLoadingMore: false,
        ),
      );
    } catch (e) {
      emit(state.copyWith(isLoadingMore: false, errorMessage: e.toString()));
    }
  }
}
