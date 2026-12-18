import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

import '../../domain/repositories/search_repository.dart';
import '../data_sources/search_remote_data_source.dart';

class SearchRepositoryImpl implements SearchRepository {
  final SearchRemoteDataSource remoteDataSource;

  SearchRepositoryImpl(this.remoteDataSource);

  @override
  Future<List<HomeProductEntity>> searchProducts(String keyword) {
    return remoteDataSource.searchProducts(keyword);
  }
}
