import 'package:get_it/get_it.dart';
import 'package:spotify/data/repository/auth/auth_repo_impl.dart';
import 'package:spotify/data/sources/auth/auth_data_sources.dart';
import 'package:spotify/domain/repository/auth/auth_repo.dart';
import 'package:spotify/domain/usecases/auth/sign_up_usecase.dart';

final sl = GetIt.instance;
Future<void> init() async {
  // Repository
  sl.registerLazySingleton<AuthRepo>(() => AuthRepoImpl());
  // Data sources
  sl.registerLazySingleton<AuthDataSources>(() => AuthDataSourcesImpl());
  // Usecases
  sl.registerLazySingleton<SignUpUsecase>(() => SignUpUsecase());
}
