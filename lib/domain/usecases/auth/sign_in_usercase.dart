import 'package:dartz/dartz.dart';
import 'package:spotify/core/usecase/usecase.dart';
import 'package:spotify/data/models/auth/sigin_user_req.dart';
import 'package:spotify/domain/repository/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class SignInUsecase implements UseCase<Either, SiginUserReq> {
  @override
  Future<Either> call({SiginUserReq? params}) async {
    return await sl<AuthRepo>().signIn(params!);
  }
}
