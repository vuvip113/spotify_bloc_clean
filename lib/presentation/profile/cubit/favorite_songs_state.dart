part of 'favorite_songs_cubit.dart';

@immutable
sealed class FavoriteSongsState {}

final class FavoriteSongsInitial extends FavoriteSongsState {}

final class FavoriteSongsLoading extends FavoriteSongsState {}

final class FavoriteSongsLoaded extends FavoriteSongsState {
  final List<SongEntity> favoriteSongs;

  FavoriteSongsLoaded(this.favoriteSongs);
}

final class FavoriteSongsError extends FavoriteSongsState {
  final String message;

  FavoriteSongsError(this.message);
}
