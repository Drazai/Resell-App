import 'package:testing/domain/product%20resell/entiti/resell_entity.dart';

abstract class ResellDisplayState {}

class ProductsInitialState extends ResellDisplayState {}

class ResellLoading extends ResellDisplayState {}

class ResellLoaded extends ResellDisplayState {
  final List<ResellEntity> resell;
  ResellLoaded({required this.resell});
}

class LoadResellFailure extends ResellDisplayState {}
