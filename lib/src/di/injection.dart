import 'package:get_it/get_it.dart';
import 'package:syncapi/src/data/repository/app_repository_impl.dart';
import 'package:syncapi/src/domain/repository/app_repository.dart';
import 'package:syncapi/src/presentation/cubit/todos_cubit/todos_cubit.dart';
import 'package:syncapi/src/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:syncapi/src/presentation/cubit/photos_cubit/photos_cubit.dart';

final GetIt getIt = GetIt.instance;

Future<void> configureDependencies() async {
  // Repository
  getIt.registerLazySingleton<AppRepository>(() => AppRepositoryImpl());

  // Cubits (register factories so each consumer gets a fresh instance)
  getIt.registerFactory<TodosCubit>(() => TodosCubit(getIt<AppRepository>()));
  getIt.registerFactory<PostCubit>(() => PostCubit(getIt<AppRepository>()));
  getIt.registerFactory<PhotosCubit>(() => PhotosCubit(getIt<AppRepository>()));
}
