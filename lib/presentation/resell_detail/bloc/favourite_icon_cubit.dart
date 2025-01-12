import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';
import 'package:testing/domain/product%20resell/usecases/add_or_remove_fav.dart';
import 'package:testing/domain/product%20resell/usecases/is_fav.dart';
import 'package:testing/service_locator.dart';

class FavouriteIconCubit extends Cubit<bool> {
  FavouriteIconCubit() : super(false);

  void isFavorite(String productId) async {
    var result = await sl<IsFavouriteUseCase>().call(params: productId);
    emit(result);
  }

  void onTap(ResellEntity product) async {
    var result =
        await sl<AddOrRemoveFavoriteResellUseCase>().call(params: product);
    result.fold((error) {}, (data) {
      emit(data);
    });
  }
}
