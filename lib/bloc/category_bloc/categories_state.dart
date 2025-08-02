part of 'categories_bloc.dart';

sealed class CategoriesState extends Equatable {
  const CategoriesState();

  @override
  List<Object> get props => [];
}

final class CategoriesListState extends CategoriesState {
 final ApiResponse<List<CategoryModel>> categories;


  const CategoriesListState({required this.categories});

  @override
  List<Object> get props => [categories];
}
