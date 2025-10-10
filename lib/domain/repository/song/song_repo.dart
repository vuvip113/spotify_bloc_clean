import 'package:dartz/dartz.dart';

abstract class SongRepository {
  Future<Either> getSongs();
  Future<Either> getPlaylist();
  Future<Either> addOrRemoveFavor(String songId);
  Future<bool> isFavor(String songId);
  Future<Either> getFavors();
}
