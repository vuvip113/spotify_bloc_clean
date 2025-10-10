import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_storage/firebase_storage.dart';
import 'package:get_it/get_it.dart';
import 'package:spotify/data/repository/auth/auth_repo_impl.dart';
import 'package:spotify/data/repository/song/song_repo_impl.dart';
import 'package:spotify/data/sources/auth/auth_data_sources.dart';
import 'package:spotify/data/sources/song/song_data_source.dart';
import 'package:spotify/domain/repository/auth/auth_repo.dart';
import 'package:spotify/domain/repository/song/song_repo.dart';
import 'package:spotify/domain/usecases/auth/get_user.dart';
import 'package:spotify/domain/usecases/auth/sign_in_usercase.dart';
import 'package:spotify/domain/usecases/auth/sign_up_usecase.dart';
import 'package:spotify/domain/usecases/song/add_or_remove_favor.dart';
import 'package:spotify/domain/usecases/song/get_favor_songs.dart';
import 'package:spotify/domain/usecases/song/get_playlist.dart';
import 'package:spotify/domain/usecases/song/is_favor.dart';
import 'package:spotify/domain/usecases/song/song_usecase.dart';
import 'package:spotify/domain/usecases/song/upload_song_use_case%20.dart';

final sl = GetIt.instance;
Future<void> init() async {
  // Data sources
  sl.registerLazySingleton<AuthDataSources>(() => AuthDataSourcesImpl());
  sl.registerLazySingleton<SongDataSource>(
    () => SongDataSourceImpl(
      storage: FirebaseStorage.instance,
      firestore: FirebaseFirestore.instance,
    ),
  );

  // Repository
  sl.registerLazySingleton<AuthRepo>(() => AuthRepoImpl());

  sl.registerLazySingleton<SongRepository>(
    () => SongRepoImpl(songDataSource: sl<SongDataSource>()),
  );

  // Usecases
  sl.registerLazySingleton<SignUpUsecase>(() => SignUpUsecase());
  sl.registerLazySingleton<SignInUsecase>(() => SignInUsecase());
  sl.registerLazySingleton<GetUserUseCase>(() => GetUserUseCase());

  sl.registerLazySingleton<SongUsecase>(
    () => SongUsecase(songRepository: sl<SongRepository>()),
  );
  sl.registerLazySingleton<GetPlaylist>(
    () => GetPlaylist(songRepository: sl<SongRepository>()),
  );
  // AddOrRemoveFavor
  sl.registerLazySingleton<AddOrRemoveFavor>(
    () => AddOrRemoveFavor(songRepository: sl<SongRepository>()),
  );
  // IsFavor
  sl.registerLazySingleton<IsFavor>(
    () => IsFavor(songRepository: sl<SongRepository>()),
  );
  sl.registerLazySingleton<GetFavorSongs>(
    () => GetFavorSongs(songRepository: sl<SongRepository>()),
  );
  sl.registerLazySingleton<UploadSongUseCase>(
    () => UploadSongUseCase(sl<SongRepository>()),
  );
}
