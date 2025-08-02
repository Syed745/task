import 'package:task/config/app_urls.dart';
import 'package:task/data/network/network_services_api.dart';
import 'package:task/model/product_list_model.dart';
import 'package:task/repository/product_repository/product_repository.dart';

class ProductHttpApiRepository implements ProductRepository {
  final _getApiServices = NetworkServicesApi();

  @override
  Future<ProductResponse> getProducts() async {
    final response = await _getApiServices.getApi(AppUrl.productEndPoint);
    print(response);
    return ProductResponse.fromJson(response);
  }
}
