import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:spotify/domain/usecases/song/add_or_remove_favor.dart';
import 'package:spotify/service_locator.dart';

part 'favorite_button_state.dart';

class FavoriteButtonCubit extends Cubit<FavoriteButtonState> {
  FavoriteButtonCubit() : super(FavoriteButtonInitial());

  void updateFavoriteStatus(String songId) async {
    var result = await sl<AddOrRemoveFavor>().call(params: songId);

    result.fold(
      (failure) {
        // Xử lý lỗi nếu cần
      },
      (isFavor) {
        emit(FavoriteButtonUpdated(isFavor: isFavor));
      },
    );
  }
}
