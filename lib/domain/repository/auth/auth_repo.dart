import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/auth/sigin_user_req.dart';
import 'package:spotify/data/models/auth/user_model.dart';

abstract class AuthRepo {
  Future<Either> signIn(SiginUserReq userModel);
  Future<Either> signUp(UserModel userModel);
  Future<Either> getUser();
}
