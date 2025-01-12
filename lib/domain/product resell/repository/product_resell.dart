import 'package:dartz/dartz.dart';
import 'package:testing/data/resell/models/create_resell.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';

abstract class ProductResellRepo {
  Future<Either> selling(ResellCreationReq resell);
  Future<Either> getCategories();
  Future<Either> getProductResell();
  Future<Either> getProductResellByCategoryId(String categoryId);
  Future<Either> getProductByTitle(String title);
  Future<Either> addOrRemoveFavoriteProduct(ResellEntity product);
  Future<bool> isFavorite(String productId);
  Future<Either> getFavoritesProducts();
}
