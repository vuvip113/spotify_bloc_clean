import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/domain/entities/song/song.dart';
import 'package:spotify/domain/usecases/song/song_usecase.dart';

part 'news_songs_state.dart';

class NewsSongsCubit extends Cubit<NewsSongsState> {
  final SongUsecase songUsecase;

  NewsSongsCubit({required this.songUsecase}) : super(NewsSongsInitial());

  Future<void> fetchNewSongs() async {
    emit(NewsSongsLoading());
    try {
      final result = await songUsecase.call();

      result.fold(
        (failure) => emit(NewsSongsLoadFailure(failure)),
        (songs) => emit(NewsSongsLoaded(songs: songs)),
      );
    } catch (e) {
      emit(NewsSongsLoadFailure('Lỗi bất ngờ: ${e.toString()}'));
      print('Lỗi bất ngờ: ${e.toString()}');
    }
  }
}
