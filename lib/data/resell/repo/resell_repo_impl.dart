import 'package:dartz/dartz.dart';
import 'package:testing/data/resell/models/create_resell.dart';
import 'package:testing/data/resell/models/resell_model.dart';
import 'package:testing/data/resell/source/ResellFirebaseService.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/domain/product%20resell/repository/product_resell.dart';
import 'package:testing/service_locator.dart';

class ResellRepoImpl extends ProductResellRepo {
  @override
  Future<Either> selling(ResellCreationReq resell) {
    return sl<ResellFirebaseService>().selling(resell);
  }

  @override
  Future<Either> getCategories() async {
    return sl<ResellFirebaseService>().getCategories();
  }

  @override
  Future<Either> getProductResell() async {
    var returnedData = await sl<ResellFirebaseService>().getProductResell();
    return returnedData.fold((error) {
      return Left(error);
    }, (data) {
      return Right(List.from(data)
          .map((e) => ResellModel.fromMap(e).toEntity())
          .toList());
    });
  }

  @override
  Future<Either> getProductResellByCategoryId(String categoryId) async {
    var returnedData = await sl<ResellFirebaseService>()
        .getProductResellByCategoryId(categoryId);
    return returnedData.fold((error) {
      return Left(error);
    }, (data) {
      return Right(List.from(data)
          .map((e) => ResellModel.fromMap(e).toEntity())
          .toList());
    });
  }

  @override
  Future<Either> getProductByTitle(String title) async {
    var returnedData =
        await sl<ResellFirebaseService>().getProductByTitle(title);
    return returnedData.fold((error) {
      return Left(error);
    }, (data) {
      return Right(List.from(data)
          .map((e) => ResellModel.fromMap(e).toEntity())
          .toList());
    });
  }

  @override
  Future<Either> addOrRemoveFavoriteProduct(ResellEntity product) async {
    var returnedData =
        await sl<ResellFirebaseService>().addOrRemoveFavoriteProduct(product);
    return returnedData.fold((error) {
      return Left(error);
    }, (data) {
      return Right(data);
    });
  }

  @override
  Future<Either> getFavoritesProducts() async {
    var returnedData = await sl<ResellFirebaseService>().getFavoritesProducts();
    return returnedData.fold((error) {
      return Left(error);
    }, (data) {
      return Right(List.from(data)
          .map((e) => ResellModel.fromMap(e).toEntity())
          .toList());
    });
  }

  @override
  Future<bool> isFavorite(String productId) async {
    return await sl<ResellFirebaseService>().isFavorite(productId);
  }
}
