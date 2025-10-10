part of 'upload_song_cubit.dart';

sealed class UploadSongState extends Equatable {
  const UploadSongState();

  @override
  List<Object?> get props => [];
}

// Trạng thái khởi tạo
final class UploadSongInitial extends UploadSongState {}

// Trạng thái đang upload
final class UploadSongLoading extends UploadSongState {}

// Trạng thái upload thành công
final class UploadSongSuccess extends UploadSongState {
  final SongEntity song;
  const UploadSongSuccess(this.song);

  @override
  List<Object?> get props => [song];
}

// Trạng thái upload thất bại
final class UploadSongFailure extends UploadSongState {
  final Failure failure;
  const UploadSongFailure(this.failure);

  @override
  List<Object?> get props => [failure];
}
