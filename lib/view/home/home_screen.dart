// ignore_for_file: prefer_const_constructors

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../bloc/product_bloc/product_bloc.dart';
import '../../bloc/product_detail_bloc/product_detail_bloc.dart';
import '../../config/custom widget/component/search_bar.dart';
import '../../model/product_list_model.dart';
import '../../utils/enum.dart';
import 'product_detail/product_detail_view.dart';
import '../../config/custom widget/component/product_custom_card.dart';

class ProductScreen extends StatefulWidget {
  const ProductScreen({super.key});

  @override
  State<ProductScreen> createState() => _ProductScreenState();
}

class _ProductScreenState extends State<ProductScreen> {
  TextEditingController searchController = TextEditingController();

  // 🔹 Local lists for filtering
  List<Product> allProducts = [];
  List<Product> filteredProducts = [];

  @override
  void initState() {
    super.initState();
    // Fetch products from API via Bloc
    context.read<ProductBloc>().add(FetchProductEvent());
  }

  // 🔹 Local filter function
  void filterProducts(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredProducts = allProducts;
      } else {
        filteredProducts = allProducts
            .where((product) =>
                product.title.toLowerCase().contains(query.toLowerCase()) ||
                product.brand
                    .toString()
                    .toLowerCase()
                    .contains(query.toLowerCase()) ||
                product.category.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text('Products'),
        centerTitle: true,
        backgroundColor: Colors.white,
      ),
      body: BlocListener<ProductDetailBloc, ProductDetailState>(
        listener: (context, state) {
          if (state is ProductDetailLoadedState) {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (context) =>
                    ProductDetailScreen(product: state.product),
              ),
            );
          } else if (state is ProductDetailErrorState) {
            ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Failed to load product detail")),
            );
          }
        },
        child: Column(
          children: [
            // 🔹 Search Field
            Padding(
              padding: const EdgeInsets.only(left: 15, right: 15).r,
              child: CustomSearchBar(
                hintText: 'Search products...',
                onChanged: filterProducts,
                controller: searchController,
              ),
            ),

            // 🔹 Product List
            Expanded(
              child: BlocBuilder<ProductBloc, ProductList>(
                builder: (context, state) {
                  final apiResponse = state.product;

                  switch (apiResponse.status) {
                    case Status.loading:
                      return const Center(child: CircularProgressIndicator());

                    case Status.completed:
                      // 🔹 Update local lists on first load
                      if (allProducts.isEmpty) {
                        allProducts = (apiResponse.data?.products ?? []);
                        filteredProducts = allProducts;
                      }

                      if (filteredProducts.isEmpty) {
                        return const Center(child: Text("No products found"));
                      }

                      return ListView.builder(
                        itemCount: filteredProducts.length,
                        itemBuilder: (context, index) {
                          final product = filteredProducts[index];
                          return GestureDetector(
                            onTap: () {
                              context.read<ProductDetailBloc>().add(
                                    FetchProductDetailEvent(
                                        productId: product.id),
                                  );
                            },
                            child: ProductCard(
                              imageUrl: product.images.firstOrNull ?? '',
                              productName: product.title,
                              price: product.price,
                              rating: product.rating,
                              brand: product.brand.toString(),
                              category: product.category,
                            ),
                          );
                        },
                      );

                    case Status.error:
                      return Center(
                          child: Text('Error: ${apiResponse.message}'));
                    case null:
                      return const Center(child: Text('Unknown error'));
                  }
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
