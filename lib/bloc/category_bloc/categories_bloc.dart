import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:task/data/response/api_response.dart';
import 'package:task/model/categories_model.dart';
import 'package:task/repository/categories_repository/category_repository.dart';
import 'package:equatable/equatable.dart';

part 'categories_event.dart';
part 'categories_state.dart';

class CategoriesBloc extends Bloc<ProductEvent, CategoriesListState> {
  CategoriesRepository categoriesRepository;
  CategoriesBloc({required this.categoriesRepository})
      : super(CategoriesListState(categories: ApiResponse.loading())) {
    on<FetchProductEvent>(fetchProductListApi);
  }

  Future<void> fetchProductListApi(
      FetchProductEvent event, Emitter<CategoriesListState> emit) async {
    await categoriesRepository.getCategories().then((value) {
      emit(CategoriesListState(categories: ApiResponse.completed(value)));
      print(value);
    }).onError((error, stackTrace) {
      emit(
          CategoriesListState(categories: ApiResponse.error(error.toString())));
    });
  }
}
