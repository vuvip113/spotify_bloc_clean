import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/domain/entities/song/song.dart';
import 'package:spotify/domain/usecases/song/get_playlist.dart';

part 'play_list_state.dart';

class PlayListCubit extends Cubit<PlayListState> {
  final GetPlaylist getPlaylist;
  PlayListCubit({required this.getPlaylist}) : super(PlayListInitial());

  Future<void> getPlayList() async {
    emit(PlayListLoading());
    try {
      final result = await getPlaylist.call();

      result.fold(
        (failure) => emit(PlayListLoadFailure(failure)),
        (songs) => emit(PlayListLoaded(songs)),
      );
    } catch (e) {
      emit(PlayListLoadFailure('Lỗi bất ngờ: ${e.toString()}'));
      print('Lỗi bất ngờ: ${e.toString()}');
    }
  }
}
