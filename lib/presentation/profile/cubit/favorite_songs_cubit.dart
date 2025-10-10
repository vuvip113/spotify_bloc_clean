import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/domain/entities/song/song.dart';
import 'package:spotify/domain/usecases/song/get_favor_songs.dart';

part 'favorite_songs_state.dart';

class FavoriteSongsCubit extends Cubit<FavoriteSongsState> {
  final GetFavorSongs getFavorSongs;

  FavoriteSongsCubit(this.getFavorSongs) : super(FavoriteSongsInitial());

  List<SongEntity> favoriteSongs = [];

  Future<void> getFavoriteSongs() async {
    emit(FavoriteSongsLoading());
    try {
      final result = await getFavorSongs.call();

      result.fold(
        (failure) => emit(
          FavoriteSongsError(
            failure.message ?? 'Failed to load favorite songs',
          ),
        ),
        (songs) {
          favoriteSongs = songs;
          emit(FavoriteSongsLoaded(favoriteSongs));
        },
      );
    } catch (e) {
      emit(FavoriteSongsError('Unexpected error: $e'));
    }
  }
}
