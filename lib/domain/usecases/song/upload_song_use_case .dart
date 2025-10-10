import 'package:dartz/dartz.dart';
import 'package:spotify/core/errors/failures.dart';
import 'package:spotify/domain/entities/song/song.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';

class UploadSongUseCase {
  final SongRepository repository;

  UploadSongUseCase(this.repository);

  Future<Either<Failure, SongEntity>> call({
    required String title,
    required String artist,
    required String duration,
    required DateTime releaseDate,
    required String songPath,
    required String coverPath,
  }) async {
    return await repository.uploadSong(
      title: title,
      artist: artist,
      duration: duration,
      releaseDate: releaseDate,
      songPath: songPath,
      coverPath: coverPath,
    );
  }
}
