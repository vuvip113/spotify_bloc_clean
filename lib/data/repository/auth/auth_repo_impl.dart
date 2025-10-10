import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/auth/sigin_user_req.dart';
import 'package:spotify/data/models/auth/user_model.dart';
import 'package:spotify/data/sources/auth/auth_data_sources.dart';
import 'package:spotify/domain/repository/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class AuthRepoImpl extends AuthRepo {
  @override
  Future<Either> signIn(SiginUserReq userModel) async {
    return await sl<AuthDataSources>().signIn(userModel);
  }

  @override
  Future<Either> signUp(UserModel userModel) async {
    return await sl<AuthDataSources>().signUp(userModel);
  }

  @override
  Future<Either> getUser() {
    return sl<AuthDataSources>().getUser();
  }
}
