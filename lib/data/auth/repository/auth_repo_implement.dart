import 'package:dartz/dartz.dart';
import 'package:testing/data/auth/models/user.dart';
import 'package:testing/data/auth/models/user_request.dart';
//import 'package:testing/data/auth/models/user.dart';
import 'package:testing/data/auth/source/auth_firebase.dart';
// import 'package:testing/data/auth/models/user_signin_req.dart';
import 'package:testing/domain/auth/repository/auth.dart';

import '../../../service_locator.dart';
import '../models/user_signin_req.dart';

class AuthRepositoryImplement extends AuthRepository {
  @override
  Future<Either> signup(UserCreationReq user) async {
    return sl<AuthFirebaseService>().signup(user);
  }

  @override
  Future<Either> getAges() async {
    return await sl<AuthFirebaseService>().getAges();
  }

  @override
  Future<Either> signin(UserSigninReq user) async {
    return await sl<AuthFirebaseService>().signin(user);
  }

  @override
  Future<Either> sendPasswordResetEmail(String email) async {
    return await sl<AuthFirebaseService>().sendPasswordResetEmail(email);
  }

  @override
  Future<bool> isLoggedIn() async {
    return await sl<AuthFirebaseService>().isLoggedIn();
  }

  @override
  Future<Either> getUser() async {
    var user = await sl<AuthFirebaseService>().getUser();
    return user.fold((error) {
      return Left(error);
    }, (data) {
      return Right(UserModel.fromMap(data).toEntity());
    });
  }
}
