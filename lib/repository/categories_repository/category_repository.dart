import 'package:task/model/categories_model.dart';


abstract class CategoriesRepository {
  Future<List<CategoryModel>> getCategories();
}
