import 'package:testing/core/constants/app_urls.dart';

class ImageDisplayHelper {
  static String generateCategoryImageURL(String title) {
    return AppUrl.categoryImage + title + AppUrl.alt;
  }

  static String generateProductImageURL(String title) {
    return AppUrl.productImage + title + AppUrl.alt;
  }

  static String generateResellProductImageURL(String title) {
    return AppUrl.resellProductImage + title + AppUrl.alt;
  }
}
