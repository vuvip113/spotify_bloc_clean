import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/domain/entities/auth/user.dart';
import 'package:spotify/domain/usecases/auth/get_user.dart';

part 'profile_info_state.dart';

class ProfileInfoCubit extends Cubit<ProfileInfoState> {
  final GetUserUseCase getUserUseCase;
  ProfileInfoCubit(this.getUserUseCase) : super(ProfileInfoInitial());

  Future<void> getUser() async {
    var user = await getUserUseCase.call();
    user.fold(
      (failure) => emit(ProfileInfoError(failure)),
      (userEntity) => emit(ProfileInfoLoaded(userEntity)),
    );
  }
}
