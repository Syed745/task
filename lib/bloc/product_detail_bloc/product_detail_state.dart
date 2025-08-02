part of 'product_detail_bloc.dart';

abstract class ProductDetailState extends Equatable {
  const ProductDetailState();

  @override
  List<Object?> get props => [];
}

class ProductDetailInitial extends ProductDetailState {}

class ProductDetailLoadingState extends ProductDetailState {}

class ProductDetailLoadedState extends ProductDetailState {
  final ProcductDetail product;

  const ProductDetailLoadedState({required this.product});

  @override
  List<Object?> get props => [product];
}

class ProductDetailErrorState extends ProductDetailState {
  final String message;

  const ProductDetailErrorState({required this.message});

  @override
  List<Object?> get props => [message];
}
