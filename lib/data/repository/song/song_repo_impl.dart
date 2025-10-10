import 'package:dartz/dartz.dart';
import 'package:spotify/core/errors/failures.dart';
import 'package:spotify/data/models/song/song_model.dart';
import 'package:spotify/data/sources/song/song_data_source.dart';
import 'package:spotify/domain/entities/song/song.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';

class SongRepoImpl extends SongRepository {
  final SongDataSource songDataSource;

  SongRepoImpl({required this.songDataSource});

  @override
  Future<Either<String, List<SongModel>>> getSongs() {
    return songDataSource.getSongs();
  }

  @override
  Future<Either<String, List<SongModel>>> getPlaylist() async {
    return await songDataSource.getPlaylist();
  }

  @override
  Future<Either> addOrRemoveFavor(String songId) async {
    return await songDataSource.addOrRemoveFavor(songId);
  }

  @override
  Future<bool> isFavor(String songId) async {
    return await songDataSource.isFavor(songId);
  }

  @override
  Future<Either> getFavors() async {
    return await songDataSource.getFavors();
  }

  @override
  Future<Either<Failure, SongEntity>> uploadSong({
    required String title,
    required String artist,
    required String duration,
    required DateTime releaseDate,
    required String songPath,
    required String coverPath,
  }) async {
    return await songDataSource.uploadSong(
      title: title,
      artist: artist,
      duration: duration,
      releaseDate: releaseDate,
      songPath: songPath,
      coverPath: coverPath,
    );
  }
}
