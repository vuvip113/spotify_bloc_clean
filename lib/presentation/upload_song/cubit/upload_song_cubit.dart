import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:spotify/core/errors/failures.dart';
import 'package:spotify/domain/entities/song/song.dart';
import 'package:spotify/domain/usecases/song/upload_song_use_case%20.dart';
import 'package:spotify/service_locator.dart';

part 'upload_song_state.dart';

class UploadSongCubit extends Cubit<UploadSongState> {
  final UploadSongUseCase _useCase;

  UploadSongCubit()
    : _useCase = sl<UploadSongUseCase>(),
      super(UploadSongInitial());

  /// Upload song + cover
  Future<void> uploadSong({
    required String title,
    required String artist,
    required String duration,
    required DateTime releaseDate,
    required String songPath,
    required String coverPath,
  }) async {
    emit(UploadSongLoading());

    final result = await _useCase.call(
      title: title,
      artist: artist,
      duration: duration,
      releaseDate: releaseDate,
      songPath: songPath,
      coverPath: coverPath,
    );

    result.fold(
      (failure) => emit(UploadSongFailure(failure)),
      (song) => emit(UploadSongSuccess(song)),
    );
  }
}
