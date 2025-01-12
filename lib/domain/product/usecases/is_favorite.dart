import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/domain/product/repo/prodduct.dart';
import 'package:testing/service_locator.dart';

class IsFavoriteUseCase implements UseCase<bool, String> {
  @override
  Future<bool> call({String? params}) async {
    return await sl<ProductRepository>().isFavorite(params!);
  }
}
