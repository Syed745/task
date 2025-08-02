import 'dart:async';
import 'package:bloc/bloc.dart';
import 'package:task/model/procduct_detail.dart';
import 'package:equatable/equatable.dart';
import '../../repository/detail_repository/product_detail_repository.dart';

part 'product_detail_event.dart';
part 'product_detail_state.dart';

class ProductDetailBloc extends Bloc<ProductDetailEvent, ProductDetailState> {
  final ProductDetailRepository productDetailRepository;

  ProductDetailBloc({required this.productDetailRepository})
      : super(ProductDetailInitial()) {
    on<FetchProductDetailEvent>(_onFetchProductDetail);
  }

  Future<void> _onFetchProductDetail(
      FetchProductDetailEvent event, Emitter<ProductDetailState> emit) async {
    emit(ProductDetailLoadingState());

    try {
      final product = await productDetailRepository.getDetail(event.productId);
      print('✅ Loaded Product: ${product.title}');
      emit(ProductDetailLoadedState(product: product));
    } catch (e) {
      print('❌ Error: $e');
      emit(ProductDetailErrorState(message: e.toString()));
    }
  }
}
