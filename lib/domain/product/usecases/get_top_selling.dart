import 'package:dartz/dartz.dart';
import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/domain/product/repo/prodduct.dart';
import 'package:testing/service_locator.dart';

class GetTopSellingUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({dynamic params}) async {
    return await sl<ProductRepository>().getTopSelling();
  }
}
