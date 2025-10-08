import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/auth/user_model.dart';
import 'package:spotify/data/sources/auth/auth_data_sources.dart';
import 'package:spotify/domain/repository/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class AuthRepoImpl extends AuthRepo {
  @override
  Future<void> signIn() {
    // TODO: implement signIn
    throw UnimplementedError();
  }

  @override
  Future<Either> signUp(UserModel userModel) async {
    return await sl<AuthDataSources>().signUp(userModel);
  }
}
