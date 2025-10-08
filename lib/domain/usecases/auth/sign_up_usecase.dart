import 'package:dartz/dartz.dart';
import 'package:spotify/core/usecase/usecase.dart';
import 'package:spotify/data/models/auth/user_model.dart';
import 'package:spotify/domain/repository/auth/auth_repo.dart';
import 'package:spotify/service_locator.dart';

class SignUpUsecase implements UseCase<Either, UserModel> {
  @override
  Future<Either> call({UserModel? params}) async {
    return await sl<AuthRepo>().signUp(params!);
  }
}
