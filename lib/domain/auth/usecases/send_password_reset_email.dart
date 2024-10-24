import 'package:dartz/dartz.dart';
import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/domain/auth/repository/auth.dart';
import 'package:testing/service_locator.dart';

class SendPasswordResetEmailUseCase implements UseCase<Either, String> {
  @override
  Future<Either> call({String? params}) async {
    return sl<AuthRepository>().sendPasswordResetEmail(params!);
  }
}
