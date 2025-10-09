import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/domain/usecases/song/add_or_remove_favor.dart';
import 'package:spotify/domain/usecases/song/is_favor.dart';
import 'package:spotify/service_locator.dart';

class FavoriteCubit extends Cubit<Map<String, bool>> {
  FavoriteCubit() : super({});

  final _toggleFavor = sl<AddOrRemoveFavor>();
  final _checkFavor = sl<IsFavor>();

  // 🔹 Load trạng thái yêu thích 1 bài hát
  Future<void> loadFavorite(String songId) async {
    final isFavor = await _checkFavor.call(params: songId);
    emit({...state, songId: isFavor});
  }

  // 🔹 Toggle trạng thái yêu thích
  Future<void> toggleFavorite(String songId) async {
    final result = await _toggleFavor.call(params: songId);
    result.fold(
      (failure) => {},
      (isFavor) => emit({...state, songId: isFavor}),
    );
  }

  // 🔹 Kiểm tra xem bài hát có đang yêu thích không
  bool isFavorite(String songId) {
    return state[songId] ?? false;
  }
}
