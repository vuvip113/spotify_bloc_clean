import 'package:spotify/core/usecase/usecase.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';

class IsFavor implements UseCase<bool, String> {
  final SongRepository songRepository;

  IsFavor({required this.songRepository});

  @override
  Future<bool> call({String? params}) async {
    return await songRepository.isFavor(params!);
  }
}
