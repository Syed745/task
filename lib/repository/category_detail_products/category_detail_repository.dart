import '../../model/category_product.dart';

abstract class CategoryDetailRepository {
  Future<ProductListResponse> getCategoryProduct(String categoryName);
}
