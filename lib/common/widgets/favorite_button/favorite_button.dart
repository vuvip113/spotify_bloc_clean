import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:spotify/common/bloc/favorite_cubit.dart';
import 'package:spotify/domain/entities/song/song.dart';

class FavoriteButton extends StatefulWidget {
  final SongEntity songEntity;
  final VoidCallback? function;
  final bool initialFavor;
  const FavoriteButton({
    required this.songEntity,
    this.function,
    super.key,
    this.initialFavor = false,
  });

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  late bool isFavor;
  @override
  void initState() {
    super.initState();
    // 🔹 Chỉ gọi 1 lần khi widget được khởi tạo
    context.read<FavoriteCubit>().loadFavorite(widget.songEntity.songId);
    isFavor = widget.initialFavor;
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavoriteCubit, Map<String, bool>>(
      builder: (context, state) {
        final isFavor = state[widget.songEntity.songId] ?? false;

        return IconButton(
          onPressed: () {
            context.read<FavoriteCubit>().toggleFavorite(
              widget.songEntity.songId,
            );
            widget.function?.call();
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
