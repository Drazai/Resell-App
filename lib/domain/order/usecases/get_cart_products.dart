import 'package:dartz/dartz.dart';
import 'package:testing/domain/order/repository/order.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';

class GetCartProductsUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({dynamic params}) async {
    return sl<OrderRepository>().getCartProducts();
  }
}
