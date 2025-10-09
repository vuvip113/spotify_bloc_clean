import 'package:dartz/dartz.dart';
import 'package:spotify/core/usecase/usecase.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';

class SongUsecase implements UseCase<Either, dynamic> {
  final SongRepository songRepository;

  SongUsecase({required this.songRepository});

  @override
  Future<Either> call({params}) async {
    return await songRepository.getSongs();
  }
}
