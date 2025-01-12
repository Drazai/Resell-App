import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/common/bloc/products/products_display_state.dart';
import 'package:testing/core/usecase/usecase.dart';

class ProductsDisplayCubit extends Cubit<ProductsDisplayState> {
  final UseCase useCase;
  ProductsDisplayCubit({required this.useCase}) : super(ProductsInitialState());

  void displayProducts({dynamic params}) async {
    emit(ProductLoading());
    var returnedData = await useCase.call(params: params);
    returnedData.fold((error) {
      emit(LoadProductFailure());
    }, (data) {
      emit(ProductLoaded(products: data));
    });
  }

  void displayInitial() {
    emit(ProductsInitialState());
  }
}
