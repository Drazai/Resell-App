import 'package:testing/domain/product/entity/product_entity.dart';

abstract class ProductsDisplayState {}

class ProductsInitialState extends ProductsDisplayState {}

class ProductLoading extends ProductsDisplayState {}

class ProductLoaded extends ProductsDisplayState {
  final List<ProductEntity> products;
  ProductLoaded({required this.products});
}

class LoadProductFailure extends ProductsDisplayState {}
