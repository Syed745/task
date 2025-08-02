part of 'product_detail_bloc.dart';

abstract class ProductDetailEvent extends Equatable {
  const ProductDetailEvent();

  @override
  List<Object> get props => [];
}

class FetchProductDetailEvent extends ProductDetailEvent {
  final int productId;

  const FetchProductDetailEvent({required this.productId});

  @override
  List<Object> get props => [productId];
}
