import 'package:task/config/app_urls.dart';
import 'package:task/data/network/network_services_api.dart';

import '../../model/category_product.dart';
import 'category_detail_repository.dart';

class CategoryDetailHttpApiRepository implements CategoryDetailRepository {
  final _getApiServices = NetworkServicesApi();

  @override
  Future<ProductListResponse> getCategoryProduct(String categoryName) async {
    final response = await _getApiServices
        .getApi('${AppUrl.categoryDetail}$categoryName');

    // Parse the response as List<CategoryModel>
    return ProductListResponse.fromJson(response);
  }
}
