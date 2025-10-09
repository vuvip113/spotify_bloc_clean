import 'package:dartz/dartz.dart';
import 'package:spotify/data/models/song/song_model.dart';
import 'package:spotify/data/sources/song/song_data_source.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';

class SongRepoImpl extends SongRepository {
  final SongDataSource songDataSource;

  SongRepoImpl({required this.songDataSource});

  @override
  Future<Either<String, List<SongModel>>> getSongs() {
    return songDataSource.getSongs();
  }

  @override
  Future<Either<String, List<SongModel>>> getPlaylist() {
    return songDataSource.getPlaylist();
  }

  @override
  Future<Either> addOrRemoveFavor(String songId) {
    return songDataSource.addOrRemoveFavor(songId);
  }

  @override
  Future<bool> isFavor(String songId) {
    return songDataSource.isFavor(songId);
  }
}
