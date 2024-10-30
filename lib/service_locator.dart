import 'package:get_it/get_it.dart';
import 'package:testing/data/auth/repository/auth_repo_implement.dart';
import 'package:testing/data/auth/source/auth_firebase.dart';
import 'package:testing/data/category/repo/categoryd.dart';
import 'package:testing/domain/auth/repository/auth.dart';
import 'package:testing/domain/auth/usecases/get_ages.dart';
import 'package:testing/domain/auth/usecases/get_user.dart';
import 'package:testing/domain/auth/usecases/is_logged_in.dart';
import 'package:testing/domain/auth/usecases/send_password_reset_email.dart';
import 'package:testing/domain/auth/usecases/signin.dart';
import 'package:testing/domain/auth/usecases/signup.dart';
import 'package:testing/domain/category/repo/category.dart';
import 'package:testing/domain/category/usecases/get_category.dart';

import 'data/category/source/category_firebase_service.dart';

//sl = service locator
final sl = GetIt.instance;
Future<void> initializeDependecies() async {
  //
  //service
  sl.registerSingleton<AuthFirebaseService>(
    AuthFirebaseServiceImplement(),
  );
  sl.registerSingleton<CategoryFirebaseService>(
    CategoryFirebaseServiceImpl(),
  );

  //repo
  sl.registerSingleton<AuthRepository>(
    AuthRepositoryImplement(),
  );

  sl.registerSingleton<CategoryRepository>(
    CategoryRepositoryImpl(),
  );

  //use cases
  sl.registerSingleton<SignupUseCase>(
    SignupUseCase(),
  );
  sl.registerSingleton<GetAgesUseCase>(
    GetAgesUseCase(),
  );

  sl.registerSingleton<SigninUseCase>(
    SigninUseCase(),
  );
  sl.registerSingleton<SendPasswordResetEmailUseCase>(
    SendPasswordResetEmailUseCase(),
  );

  sl.registerSingleton<IsLoggedInUseCase>(
    IsLoggedInUseCase(),
  );
  sl.registerSingleton<GetUserUseCase>(
    GetUserUseCase(),
  );
  sl.registerSingleton<GetCategoriesUseCase>(
    GetCategoriesUseCase(),
  );
}
