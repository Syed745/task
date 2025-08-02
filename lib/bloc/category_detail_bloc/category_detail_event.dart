part of 'category_detail_bloc.dart';

abstract class CategoryDetailEvent extends Equatable {
  const CategoryDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchCategoryDetailEvent extends CategoryDetailEvent {
  final String categoryName;

  const FetchCategoryDetailEvent({required this.categoryName});

  @override
  List<Object> get props => [categoryName];
}
