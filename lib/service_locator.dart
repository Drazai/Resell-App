import 'package:get_it/get_it.dart';
import 'package:testing/data/auth/repository/auth_repo_implement.dart';
import 'package:testing/data/auth/source/auth_firebase.dart';
import 'package:testing/domain/auth/repository/auth.dart';
import 'package:testing/domain/auth/usecases/get_ages.dart';
import 'package:testing/domain/auth/usecases/send_password_reset_email.dart';
import 'package:testing/domain/auth/usecases/signup.dart';

//sl = service locator
final sl = GetIt.instance;
Future<void> initializeDependecies() async {
  //
  //service
  sl.registerSingleton<AuthFirebaseService>(
    AuthFirebaseServiceImplement(),
  );

  //repo
  sl.registerSingleton<AuthRepository>(
    AuthRepositoryImplement(),
  );

  //use cases
  sl.registerSingleton<SignupUseCase>(
    SignupUseCase(),
  );
  sl.registerSingleton<GetAgesUseCase>(
    GetAgesUseCase(),
  );
  sl.registerSingleton<SendPasswordResetEmailUseCase>(
      SendPasswordResetEmailUseCase());
}
