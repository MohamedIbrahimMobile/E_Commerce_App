import '../../domain/entities/saved_product_entity.dart';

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
  final List<SavedProductEntity> items;

  const SavedSuccessState(this.items);
}

class SavedActionSuccessState extends SavedState {
  final String message;
  final List<SavedProductEntity> items;

  const SavedActionSuccessState(this.message, this.items);
}

class SavedErrorState extends SavedState {
  final String message;

  const SavedErrorState(this.message);
}
