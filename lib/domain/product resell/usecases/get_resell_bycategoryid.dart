import 'package:dartz/dartz.dart';
import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/domain/product%20resell/repository/product_resell.dart';
import 'package:testing/service_locator.dart';

class GetProductsResellByCategoryIdUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({dynamic params}) async {
    return await sl<ProductResellRepo>().getProductResellByCategoryId(params!);
  }
}
