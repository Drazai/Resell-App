import 'package:dartz/dartz.dart';
import 'package:testing/domain/order/repository/order.dart';
import 'package:testing/service_locator.dart';

import '../../../core/usecase/usecase.dart';

class GetOrdersUseCase implements UseCase<Either, dynamic> {
  @override
  Future<Either> call({dynamic params}) async {
    return sl<OrderRepository>().getOrders();
  }
}
