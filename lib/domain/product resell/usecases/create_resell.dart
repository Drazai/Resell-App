import 'package:dartz/dartz.dart';
import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/data/resell/models/create_resell.dart';
import 'package:testing/domain/product%20resell/repository/product_resell.dart';
import 'package:testing/service_locator.dart';

class CreateResellUseCase implements UseCase<Either, ResellCreationReq> {
  @override
  Future<Either> call({ResellCreationReq? params}) async {
    return await sl<ProductResellRepo>().selling(params!);
  }
}
