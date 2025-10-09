import 'package:dartz/dartz.dart';
import 'package:spotify/core/usecase/usecase.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';

class GetPlaylist implements UseCase<Either, dynamic> {
  final SongRepository songRepository;

  GetPlaylist({required this.songRepository});

  @override
  Future<Either> call({params}) async {
    return await songRepository.getPlaylist();
  }
}
