import '../../model/procduct_detail.dart';

abstract class ProductDetailRepository {
  Future<ProcductDetail> getDetail(int id);
}
