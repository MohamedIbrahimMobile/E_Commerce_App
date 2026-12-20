import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

abstract class SavedState {
  const SavedState();
}

class SavedInitialState extends SavedState {
  const SavedInitialState();
}

class SavedLoadingState extends SavedState {
  const SavedLoadingState();
}

class SavedSuccessState extends SavedState {
  final List<HomeProductEntity> items;

  const SavedSuccessState(this.items);
}

class SavedActionSuccessState extends SavedState {
  final String message;
  final List<HomeProductEntity> items;

  const SavedActionSuccessState(this.message, this.items);
}

class SavedActionErrorState extends SavedState {
  final String message;

  const SavedActionErrorState(this.message);
}

class SavedErrorState extends SavedState {
  final String message;

  const SavedErrorState(this.message);
}
