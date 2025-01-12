import 'package:dartz/dartz.dart';
import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/domain/product/entity/product_entity.dart';
import 'package:testing/domain/product/repo/prodduct.dart';
import 'package:testing/service_locator.dart';

class AddOrRemoveFavoriteProductUseCase
    implements UseCase<Either, ProductEntity> {
  @override
  Future<Either> call({ProductEntity? params}) async {
    return await sl<ProductRepository>().addOrRemoveFavoriteProduct(params!);
  }
}
