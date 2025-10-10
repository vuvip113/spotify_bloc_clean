import 'package:dartz/dartz.dart';
import 'package:spotify/core/errors/failures.dart';
import 'package:spotify/domain/entities/song/song.dart';

abstract class SongRepository {
  Future<Either> getSongs();
  Future<Either> getPlaylist();
  Future<Either> addOrRemoveFavor(String songId);
  Future<bool> isFavor(String songId);
  Future<Either> getFavors();

  Future<Either<Failure, SongEntity>> uploadSong({
    required String title,
    required String artist,
    required String duration,
    required DateTime releaseDate,
    required String songPath,
    required String coverPath,
  });
}
