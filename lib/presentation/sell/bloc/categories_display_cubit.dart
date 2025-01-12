import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/domain/product%20resell/usecases/get_categories.dart';
import 'package:testing/presentation/sell/bloc/categories_display_states.dart';
import 'package:testing/service_locator.dart';

class CategoriessDisplayCubit extends Cubit<ChooseCatDisplayState> {
  CategoriessDisplayCubit() : super(ChooseCatLoading());

  void displayCategories() async {
    var returnedData = await sl<GetCategoriesUsecase>().call();

    returnedData.fold(
        //LEFT
        (message) {
      emit(ChooseCatLoadFailure(message: message));
    }, //RIGHT
        (data) {
      emit(ChooseCatLoaded(category: data));
    });
  }
}
