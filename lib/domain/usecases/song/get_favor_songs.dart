import 'package:dartz/dartz.dart';
import 'package:spotify/core/usecase/usecase.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';

class GetFavorSongs implements UseCase<Either, dynamic> {
  final SongRepository songRepository;

  GetFavorSongs({required this.songRepository});

  @override
  Future<Either> call({params}) async {
    return await songRepository.getFavors();
  }
}
