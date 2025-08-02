import '../../../../model/procduct_detail.dart';

class FavouriteManager {
  static List<ProcductDetail> favourites = [];

  static void addToFavourites(ProcductDetail product) {
    if (!isFavourite(product)) {
      favourites.add(product);
    }
  }

  static void removeFromFavourites(ProcductDetail product) {
    favourites.removeWhere((item) => item.id == product.id);
  }

  static bool isFavourite(ProcductDetail product) {
    return favourites.any((item) => item.id == product.id);
  }
}
