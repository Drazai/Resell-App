import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';

abstract class ProductResellDisplayState {}

class ProductsInitialState extends ProductResellDisplayState {}

class ProductsLoading extends ProductResellDisplayState {}

class ProductsLoaded extends ProductResellDisplayState {
  final List<ResellEntity> product;
  ProductsLoaded({required this.product});
}

class LoadsProductFailure extends ProductResellDisplayState {}
