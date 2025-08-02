import '../../model/product_list_model.dart';

abstract class ProductRepository {
  Future<ProductResponse> getProducts();
}
