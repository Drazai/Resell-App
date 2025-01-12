import 'package:dartz/dartz.dart';
import 'package:testing/domain/product/repo/prodduct.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';

class GetProductsByCategoryIdUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({dynamic params}) async {
    return await sl<ProductRepository>().getProductByCategoryId(params!);
  }
}
