import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/search_products_use_case.dart';
import 'search_state.dart';

class SearchCubit extends Cubit<SearchState> {
  final SearchProductsUseCase searchProductsUseCase;

  SearchCubit(this.searchProductsUseCase) : super(const SearchState());

  Timer? _debounce;
  int _requestId = 0;

  void search(String keyword) {
    _debounce?.cancel();

    final query = keyword.trim();
    final requestId = ++_requestId;

    if (query.isEmpty) {
      emit(const SearchState());
      return;
    }

    _debounce = Timer(const Duration(milliseconds: 500), () {
      _searchProducts(query, requestId);
    });
  }

  Future<void> _searchProducts(String keyword, int requestId) async {
    emit(const SearchState(status: SearchStatus.loading));

    try {
      final products = await searchProductsUseCase(keyword);

      if (isClosed || requestId != _requestId) return;

      emit(
        SearchState(
          status: products.isEmpty ? SearchStatus.empty : SearchStatus.success,
          products: products,
        ),
      );
    } catch (e) {
      if (isClosed || requestId != _requestId) return;

      emit(
        SearchState(status: SearchStatus.failure, errorMessage: e.toString()),
      );
    }
  }

  @override
  Future<void> close() {
    _debounce?.cancel();
    return super.close();
  }
}
