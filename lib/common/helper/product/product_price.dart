import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';

class ProductPriceHelper {
  static double provideCurrentPrice(ResellEntity product) {
    return product.price != 0
        ? product.price.toDouble()
        : product.price.toDouble();
  }
}
