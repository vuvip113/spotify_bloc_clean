import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:file_picker/file_picker.dart';
import 'package:spotify/presentation/upload_song/cubit/upload_song_cubit.dart';

class UploadSongPage extends StatelessWidget {
  const UploadSongPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => UploadSongCubit(),
      child: const _UploadSongView(),
    );
  }
}

class _UploadSongView extends StatefulWidget {
  const _UploadSongView();

  @override
  State<_UploadSongView> createState() => _UploadSongViewState();
}

class _UploadSongViewState extends State<_UploadSongView> {
  final TextEditingController titleCtrl = TextEditingController();
  final TextEditingController artistCtrl = TextEditingController();
  final TextEditingController durationCtrl = TextEditingController();

  File? songFile;
  File? coverFile;

  Future<void> pickSong() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.custom,
      allowedExtensions: ['mp3', 'wav'],
    );
    if (result != null && result.files.single.path != null) {
      setState(() => songFile = File(result.files.single.path!));
    }
  }

  Future<void> pickCover() async {
    final result = await FilePicker.platform.pickFiles(
      type: FileType.image, // Chọn ảnh
    );
    if (result != null && result.files.single.path != null) {
      setState(() => coverFile = File(result.files.single.path!));
    }
  }

  void upload() {
    if (songFile == null || coverFile == null) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Chọn file nhạc và cover trước!')),
      );
      return;
    }

    // if (duration == null) {
    //   ScaffoldMessenger.of(
    //     context,
    //   ).showSnackBar(const SnackBar(content: Text('Duration phải là số')));
    //   return;
    // }

    final releaseDate = DateTime.now(); // Hoặc lấy từ input

    context.read<UploadSongCubit>().uploadSong(
      title: titleCtrl.text,
      artist: artistCtrl.text,
      duration: durationCtrl.text,
      releaseDate: releaseDate,
      songPath: songFile!.path,
      coverPath: coverFile!.path,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Upload Song")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            children: [
              TextField(
                controller: titleCtrl,
                decoration: const InputDecoration(labelText: "Title"),
              ),
              TextField(
                controller: artistCtrl,
                decoration: const InputDecoration(labelText: "Artist"),
              ),
              TextField(
                controller: durationCtrl,
                decoration: const InputDecoration(labelText: "Duration (s)"),
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: pickSong,
                    child: Text(
                      songFile != null ? "Chọn lại nhạc" : "Chọn nhạc",
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      songFile != null
                          ? songFile!.path.split('/').last
                          : "Chưa chọn",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 10),
              Row(
                children: [
                  ElevatedButton(
                    onPressed: pickCover,
                    child: Text(
                      coverFile != null ? "Chọn lại cover" : "Chọn cover",
                    ),
                  ),
                  const SizedBox(width: 10),
                  Expanded(
                    child: Text(
                      coverFile != null
                          ? coverFile!.path.split('/').last
                          : "Chưa chọn",
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              ),
              if (coverFile != null) ...[
                const SizedBox(height: 10),
                Image.file(
                  coverFile!,
                  width: 100,
                  height: 100,
                  fit: BoxFit.cover,
                ),
              ],
              const SizedBox(height: 20),
              ElevatedButton(onPressed: upload, child: const Text("Upload")),
              const SizedBox(height: 20),
              BlocBuilder<UploadSongCubit, UploadSongState>(
                builder: (context, state) {
                  if (state is UploadSongLoading) {
                    return const CircularProgressIndicator();
                  }
                  if (state is UploadSongSuccess) {
                    return Text("Upload thành công: ${state.song.title}");
                  }
                  if (state is UploadSongFailure) {
                    return Text("Lỗi: ${state.failure.message}");
                  }
                  return const SizedBox();
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
