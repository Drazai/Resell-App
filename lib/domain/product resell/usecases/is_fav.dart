import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/domain/product%20resell/repository/product_resell.dart';
import 'package:testing/service_locator.dart';

class IsFavouriteUseCase implements UseCase<bool, String> {
  @override
  Future<bool> call({String? params}) async {
    return await sl<ProductResellRepo>().isFavorite(params!);
  }
}
