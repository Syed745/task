import 'package:task/config/routes/routes_name.dart';
import 'package:task/view/home/product_detail/product_detail_view.dart';
import 'package:flutter/material.dart';

import '../../view/view.dart';
import '../custom widget/component/bottom_navigation.dart';

class Routes {
  static MaterialPageRoute generateRoute(RouteSettings settings) {
    switch (settings.name) {
      case RoutesName.home:
        return MaterialPageRoute(
          builder: (BuildContext context) => const BottomNavigation(),
        );
      case RoutesName.splash:
        return MaterialPageRoute(
          builder: (BuildContext context) => const SplashScreen(),
        );
      case RoutesName.productDetail:
        return MaterialPageRoute(
          builder: (BuildContext context) => ProductDetailScreen(),
        );

      default:
        throw Exception('Unknown route name: ${settings.name}');
    }
  }
}
