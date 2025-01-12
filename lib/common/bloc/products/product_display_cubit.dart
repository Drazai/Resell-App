import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/common/bloc/products/product_display_state.dart';
import 'package:testing/core/usecase/usecase.dart';

class ProductDisplayCubit extends Cubit<ProductResellDisplayState> {
  final UseCase useCase;
  ProductDisplayCubit({required this.useCase}) : super(ProductsInitialState());

  void displayProducts({dynamic params}) async {
    emit(ProductsLoading());
    var returnedData = await useCase.call(params: params);
    returnedData.fold((error) {
      emit(LoadsProductFailure());
    }, (data) {
      emit(ProductsLoaded(product: data));
    });
  }

  void displayInitial() {
    emit(ProductsInitialState());
  }
}
