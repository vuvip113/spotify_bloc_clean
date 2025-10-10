part of 'profile_info_cubit.dart';

@immutable
sealed class ProfileInfoState {}

final class ProfileInfoInitial extends ProfileInfoState {}

final class ProfileInfoLoading extends ProfileInfoState {}

final class ProfileInfoLoaded extends ProfileInfoState {
  final User userEntity;
  ProfileInfoLoaded(this.userEntity);
}

final class ProfileInfoError extends ProfileInfoState {
  final String message;
  ProfileInfoError(this.message);
}
