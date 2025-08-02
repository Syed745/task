import 'package:task/bloc/category_bloc/categories_bloc.dart';
import 'package:task/bloc/product_bloc/product_bloc.dart';
import 'package:task/bloc/product_detail_bloc/product_detail_bloc.dart';
import 'package:task/config/routes/routes.dart';
import 'package:task/config/routes/routes_name.dart';
import 'package:task/repository/categories_repository/category_http_api_repository.dart';
import 'package:task/repository/categories_repository/category_repository.dart';
import 'package:task/repository/detail_repository/product_detail_http_api_repository.dart';
import 'package:task/repository/detail_repository/product_detail_repository.dart';
import 'package:task/repository/product_repository/product_http_api_repository.dart';
import 'package:task/repository/product_repository/product_repository.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:task/view/home/home_screen.dart';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get_it/get_it.dart';

GetIt getIt = GetIt.instance;
// BQX-067

void main() {
  WidgetsFlutterBinding.ensureInitialized();
  // serviceController();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_, child) {
        return MultiBlocProvider(
          providers: [
            BlocProvider(
                create: (context) =>
                    ProductBloc(productRepository: ProductHttpApiRepository())),
            BlocProvider(
                create: (context) => CategoriesBloc(
                    categoriesRepository: CategoriesHttpApiRepository())),
            BlocProvider(
                create: (context) => ProductDetailBloc(
                    productDetailRepository: ProductDetailHttpApiRepository())),
          ],
          child: MaterialApp(
            title: 'Flutter Demo',
            theme: ThemeData(
              colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
              useMaterial3: true,
            ),
            initialRoute: RoutesName.splash,
            onGenerateRoute: Routes.generateRoute,
            debugShowCheckedModeBanner: false,
            home: const ProductScreen(),
          ),
        );
      },
    );
  }
}

void serviceController() {
  getIt.registerLazySingleton<ProductRepository>(
      () => ProductHttpApiRepository());
  getIt.registerLazySingleton<CategoriesRepository>(
      () => CategoriesHttpApiRepository());
  getIt.registerLazySingleton<ProductDetailRepository>(
      () => ProductDetailHttpApiRepository());
}
