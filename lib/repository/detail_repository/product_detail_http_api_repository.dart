import 'package:task/config/app_urls.dart';
import 'package:task/data/network/network_services_api.dart';
import 'package:task/model/procduct_detail.dart'; // Consider renaming this to `product_detail.dart`
import 'product_detail_repository.dart';

class ProductDetailHttpApiRepository implements ProductDetailRepository {
  final _getApiServices = NetworkServicesApi();

  @override
  Future<ProcductDetail> getDetail(int id) async {
    final url = "${AppUrl.productDetail}$id";
    final response = await _getApiServices.getApi(url);
    print('object: $response');
    return ProcductDetail.fromJson(response);
  }
}
