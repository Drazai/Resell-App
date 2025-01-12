import 'package:dartz/dartz.dart';
import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/domain/product%20resell/repository/product_resell.dart';
import 'package:testing/service_locator.dart';

class AddOrRemoveFavoriteResellUseCase
    implements UseCase<Either, ResellEntity> {
  @override
  Future<Either> call({ResellEntity? params}) async {
    return await sl<ProductResellRepo>().addOrRemoveFavoriteProduct(params!);
  }
}
