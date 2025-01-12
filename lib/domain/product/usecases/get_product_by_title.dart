import 'package:dartz/dartz.dart';
import 'package:testing/domain/product/repo/prodduct.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';

class GetProductsByTitleUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({dynamic params}) async {
    return await sl<ProductRepository>().getProductByTitle(params!);
  }
}
