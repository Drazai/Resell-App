import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/common/bloc/categories/categories_display_state.dart';
import 'package:testing/domain/category/usecases/get_category.dart';
import 'package:testing/service_locator.dart';

class CategoriesDisplayCubit extends Cubit<CategoriesDisplayState> {
  CategoriesDisplayCubit() : super(CategoriesLoading());

  void displayCategories() async {
    var returnedData = await sl<GetCategoriesUseCase>().call();
    returnedData.fold((error) {
      emit(LoadCategoryFailure());
    }, (data) {
      emit(CategoriesLoaded(categories: data));
    });
  }
}
