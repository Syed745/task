import 'package:task/config/app_urls.dart';
import 'package:task/data/network/network_services_api.dart';
import 'package:task/model/categories_model.dart';
import 'category_repository.dart';

class CategoriesHttpApiRepository implements CategoriesRepository {
  final _getApiServices = NetworkServicesApi();

  @override
  Future<List<CategoryModel>> getCategories() async {
    final response = await _getApiServices.getApi(AppUrl.productCategory);

    // Parse the response as List<CategoryModel>
    return (response as List)
        .map((json) => CategoryModel.fromJson(json))
        .toList();
  }
}
