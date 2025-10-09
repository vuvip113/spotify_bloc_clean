part of 'play_list_cubit.dart';

@immutable
sealed class PlayListState {}

final class PlayListInitial extends PlayListState {}

final class PlayListLoading extends PlayListState {}

final class PlayListLoaded extends PlayListState {
  final List<SongEntity> songs;
  PlayListLoaded(this.songs);
}

final class PlayListLoadFailure extends PlayListState {
  final String message;
  PlayListLoadFailure(this.message);
}
