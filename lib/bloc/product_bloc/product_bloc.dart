import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:task/data/response/api_response.dart';
import 'package:task/model/product_list_model.dart';
import 'package:task/repository/product_repository/product_repository.dart';
import 'package:equatable/equatable.dart';

part 'product_event.dart';
part 'product_state.dart';

class ProductBloc extends Bloc<ProductEvent, ProductList> {
  ProductRepository productRepository;
  ProductBloc({required this.productRepository})
      : super(ProductList(product: ApiResponse.loading())) {
    on<FetchProductEvent>(fetchProductListApi);
  }

  Future<void> fetchProductListApi(
      FetchProductEvent event, Emitter<ProductList> emit) async {
    await productRepository.getProducts().then((value) {
      emit(ProductList(product: ApiResponse.completed(value)));
      print(value);
    }).onError((error, stackTrace) {
      emit(ProductList(product: ApiResponse.error(error.toString())));
    });
  }
}
