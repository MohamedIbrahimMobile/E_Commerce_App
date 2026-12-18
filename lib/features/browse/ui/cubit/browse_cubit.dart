import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/use_cases/get_brands_use_case.dart';
import '../../domain/use_cases/get_categories_use_case.dart';
import 'browse_state.dart';

class BrowseCubit extends Cubit<BrowseState> {
  final GetCategoriesUseCase getCategoriesUseCase;
  final GetBrandsUseCase getBrandsUseCase;

  BrowseCubit(this.getCategoriesUseCase, this.getBrandsUseCase)
    : super(const BrowseState());

  Future<void> getBrowseData() async {
    emit(const BrowseState(status: BrowseStatus.loading));

    try {
      final categories = await getCategoriesUseCase();
      final brands = await getBrandsUseCase();

      emit(
        BrowseState(
          status: BrowseStatus.success,
          categories: categories,
          brands: brands,
        ),
      );
    } catch (e) {
      emit(
        BrowseState(status: BrowseStatus.failure, errorMessage: e.toString()),
      );
    }
  }
}
