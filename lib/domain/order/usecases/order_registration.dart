import 'package:dartz/dartz.dart';
import 'package:testing/data/order/models/order_registration_req.dart';
import 'package:testing/domain/order/repository/order.dart';
import 'package:testing/service_locator.dart';

import '../../../core/usecase/usecase.dart';

class OrderRegistrationUseCase
    implements UseCase<Either, OrderRegistrationReq> {
  @override
  Future<Either> call({OrderRegistrationReq? params}) async {
    return sl<OrderRepository>().orderRegistration(params!);
  }
}
