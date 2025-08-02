import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import '../../model/category_product.dart';
import '../../repository/category_detail_products/category_detail_repository.dart';

part 'category_detail_event.dart';
part 'category_detail_state.dart';

class CategoryDetailBloc
    extends Bloc<CategoryDetailEvent, CategoryDetailState> {
  final CategoryDetailRepository categoryDetailRepository;

  CategoryDetailBloc({required this.categoryDetailRepository})
      : super(CategoryDetailInitial()) {
    on<FetchCategoryDetailEvent>(_onFetchProductDetail);
  }

  Future<void> _onFetchProductDetail(
      FetchCategoryDetailEvent event, Emitter<CategoryDetailState> emit) async {
    emit(CategoryDetailLoadingState());

    try {
      final product =
          await categoryDetailRepository.getCategoryProduct(event.categoryName);

      emit(CategoryDetailLoadedState(category: product));
    } catch (e) {
      emit(CategoryDetailErrorState(message: e.toString()));
    }
  }
}
