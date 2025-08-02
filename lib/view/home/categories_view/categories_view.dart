import 'package:task/view/home/categories_view/category_detail.dart';
import 'package:task/view/home/categories_view/widget/categories_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../bloc/category_bloc/categories_bloc.dart';
import '../../../bloc/category_detail_bloc/category_detail_bloc.dart';
import '../../../config/custom widget/component/search_bar.dart';
import '../../../model/categories_model.dart';
import '../../../repository/categories_repository/category_http_api_repository.dart';
import '../../../repository/category_detail_products/category_detail_http_api_repository.dart';
import '../../../utils/enum.dart';

class CategoriesScreen extends StatefulWidget {
  const CategoriesScreen({super.key});

  @override
  State<CategoriesScreen> createState() => _CategoriesScreenState();
}

class _CategoriesScreenState extends State<CategoriesScreen> {
  final TextEditingController searchController = TextEditingController();

  List<CategoryModel> allCategories = [];
  List<CategoryModel> filteredCategories = [];
  Map<String, String> categoryImageMap = {};

  final List<String> images = [
    'https://cdn.dummyjson.com/product-images/beauty/essence-mascara-lash-princess/thumbnail.webp',
    "https://cdn.dummyjson.com/product-images/fragrances/calvin-klein-ck-one/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/furniture/annibale-colombo-bed/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/groceries/apple/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/home-decoration/decoration-swing/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/kitchen-accessories/bamboo-spatula/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/laptops/apple-macbook-pro-14-inch-space-grey/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/mens-shirts/blue-&-black-check-shirt/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/mens-shoes/nike-air-jordan-1-red-and-black/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/mens-watches/brown-leather-belt-watch/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/mobile-accessories/amazon-echo-plus/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/motorcycle/generic-motorcycle/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/skin-care/attitude-super-leaves-hand-soap/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/smartphones/iphone-5s/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/sports-accessories/american-football/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/sunglasses/black-sun-glasses/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/tablets/ipad-mini-2021-starlight/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/tops/blue-frock/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/vehicle/300-touring/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/womens-bags/blue-women's-handbag/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/womens-dresses/black-women's-gown/thumbnail.webp",
    "https://cdn.dummyjson.com/product-images/womens-jewellery/green-crystal-earring/thumbnail.webp",
    'https://cdn.dummyjson.com/product-images/womens-shoes/black-&-brown-slipper/thumbnail.webp',
    "https://cdn.dummyjson.com/product-images/womens-watches/iwc-ingenieur-automatic-steel/thumbnail.webp"
  ];

  void filterCategories(String query) {
    setState(() {
      if (query.isEmpty) {
        filteredCategories = allCategories;
      } else {
        filteredCategories = allCategories
            .where((category) =>
                category.name.toLowerCase().contains(query.toLowerCase()))
            .toList();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CategoriesBloc(
        categoriesRepository: CategoriesHttpApiRepository(),
      )..add(FetchProductEvent()),
      child: Scaffold(
        appBar: AppBar(
          title: const Text("Categories"),
          centerTitle: true,
          backgroundColor: Colors.white,
        ),
        body: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 15).r,
              child: CustomSearchBar(
                hintText: 'Search category...',
                onChanged: filterCategories,
                controller: searchController,
              ),
            ),
            Expanded(
              child: BlocBuilder<CategoriesBloc, CategoriesListState>(
                builder: (context, state) {
                  if (state.categories.status == Status.loading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state.categories.status == Status.completed) {
                    if (allCategories.isEmpty) {
                      allCategories = state.categories.data!.toList();
                      filteredCategories = allCategories;

                      for (int i = 0; i < allCategories.length; i++) {
                        if (i < images.length) {
                          categoryImageMap[allCategories[i].name] = images[i];
                        }
                      }
                    }

                    if (filteredCategories.isEmpty) {
                      return const Center(child: Text('No categories found'));
                    }

                    return Padding(
                      padding: const EdgeInsets.all(12.0),
                      child: GridView.builder(
                        itemCount: filteredCategories.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 2,
                          crossAxisSpacing: 12,
                          mainAxisSpacing: 12,
                          childAspectRatio: 1,
                        ),
                        itemBuilder: (context, index) {
                          final category = filteredCategories[index];
                          final imageUrl =
                              categoryImageMap[category.name] ?? '';

                          return GestureDetector(
                            onTap: () {
                              final bloc = CategoryDetailBloc(
                                categoryDetailRepository:
                                    CategoryDetailHttpApiRepository(),
                              );

                              bloc.add(FetchCategoryDetailEvent(
                                  categoryName: category.slug));

                              // Wait for success before navigation
                              bloc.stream.listen((state) {
                                if (state is CategoryDetailLoadedState) {
                                  Navigator.push(
                                    context,
                                    MaterialPageRoute(
                                      builder: (_) => BlocProvider.value(
                                        value: bloc,
                                        child: CategoryDetail(
                                            categoryDetail: state.category),
                                      ),
                                    ),
                                  );
                                } else if (state is CategoryDetailErrorState) {
                                  ScaffoldMessenger.of(context).showSnackBar(
                                    SnackBar(content: Text(state.message)),
                                  );
                                }
                              });
                            },
                            child: CategoriesWidget(
                              imageUrl: Uri.encodeFull(imageUrl),
                              productName: category.name,
                            ),
                          );
                        },
                      ),
                    );
                  } else if (state.categories.status == Status.error) {
                    return Center(
                        child: Text('Error: ${state.categories.message}'));
                  } else {
                    return const SizedBox.shrink();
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
