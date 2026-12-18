import 'package:e_commerce_app/features/home/home_tab/domain/entities/home_product_entity.dart';

class CatalogPageEntity {
  final List<HomeProductEntity> products;
  final int totalPages;

  const CatalogPageEntity({required this.products, required this.totalPages});
}
