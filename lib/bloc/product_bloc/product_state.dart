part of 'product_bloc.dart';

sealed class ProductState extends Equatable {
  const ProductState();

  @override
  List<Object> get props => [];
}

final class ProductList extends ProductState {
  final ApiResponse<ProductResponse> product;

  const ProductList({required this.product});

  @override
  List<Object> get props => [product];
}
