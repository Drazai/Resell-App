import 'package:testing/core/usecase/usecase.dart';
import 'package:testing/domain/auth/repository/auth.dart';
import 'package:testing/service_locator.dart';

class IsLoggedInUseCase implements UseCase<bool, dynamic> {
  @override
  Future<bool> call({params}) async {
    return await sl<AuthRepository>().isLoggedIn();
  }
}
