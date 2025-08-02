part of 'category_detail_bloc.dart';

abstract class CategoryDetailState extends Equatable {
  const CategoryDetailState();

  @override
  List<Object?> get props => [];
}

class CategoryDetailInitial extends CategoryDetailState {}

class CategoryDetailLoadingState extends CategoryDetailState {}

class CategoryDetailLoadedState extends CategoryDetailState {
  final ProductListResponse category;

  const CategoryDetailLoadedState({required this.category});

  @override
  List<Object?> get props => [category];
}

class CategoryDetailErrorState extends CategoryDetailState {
  final String message;

  const CategoryDetailErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
