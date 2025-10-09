import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/bloc/favorite_cubit.dart';
import 'package:spotify/domain/entities/song/song.dart';

class FavoriteButton extends StatelessWidget {
  final SongEntity songEntity;
  final VoidCallback? function;
  const FavoriteButton({required this.songEntity, this.function, super.key});

  @override
  Widget build(BuildContext context) {
    final favoriteCubit = context.read<FavoriteCubit>();

    // Khi widget được build, đảm bảo trạng thái được load sẵn
    favoriteCubit.loadFavorite(songEntity.songId);

    return BlocBuilder<FavoriteCubit, Map<String, bool>>(
      builder: (context, state) {
        final isFavor = favoriteCubit.isFavorite(songEntity.songId);

        return IconButton(
          onPressed: () {
            favoriteCubit.toggleFavorite(songEntity.songId);
            if (function != null) function!();
          },
          icon: Icon(
            isFavor ? Icons.favorite : Icons.favorite_border_outlined,
            size: 25,
            color: Colors.redAccent,
          ),
        );
      },
    );
  }
}
