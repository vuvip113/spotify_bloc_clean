import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/auth/user_model.dart';

abstract class AuthRepo {
  Future<void> signIn();
  Future<Either> signUp(UserModel userModel);
}
