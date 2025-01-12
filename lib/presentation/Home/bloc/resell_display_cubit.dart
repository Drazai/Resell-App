import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/presentation/Home/bloc/resell_display_state.dart';

class ResellDisplayCubit extends Cubit<ResellDisplayState> {
  final UseCase useCase;
  ResellDisplayCubit({required this.useCase}) : super(ProductsInitialState());

  void displayProducts({dynamic params}) async {
    emit(ResellLoading());
    var returnedData = await useCase.call(params: params);
    returnedData.fold((error) {
      emit(LoadResellFailure());
    }, (data) {
      emit(ResellLoaded(resell: data));
    });
  }

  void displayInitial() {
    emit(ProductsInitialState());
  }
}
