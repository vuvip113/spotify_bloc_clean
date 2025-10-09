import 'package:dartz/dartz.dart';
import 'package:spotify/core/usecase/usecase.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';

class AddOrRemoveFavor implements UseCase<Either, String> {
  final SongRepository songRepository;

  AddOrRemoveFavor({required this.songRepository});

  @override
  Future<Either> call({String? params}) async {
    return await songRepository.addOrRemoveFavor(params!);
  }
}
