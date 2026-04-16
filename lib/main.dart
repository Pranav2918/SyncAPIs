import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncapi/src/presentation/screen/main_screen.dart';
import 'package:syncapi/src/di/injection.dart' as di;
import 'package:get_it/get_it.dart';
import 'package:syncapi/src/presentation/cubit/todos_cubit/todos_cubit.dart';
import 'package:syncapi/src/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:syncapi/src/presentation/cubit/photos_cubit/photos_cubit.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.configureDependencies();
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // GetIt is used to create cubits via factory registration so we call
    // the registered factories inside BlocProviders. Each BlocProvider will
    // create a fresh cubit instance when needed.
    return MultiBlocProvider(
      providers: [
        BlocProvider<TodosCubit>(create: (_) => GetIt.I<TodosCubit>()),
        BlocProvider<PostCubit>(create: (_) => GetIt.I<PostCubit>()),
        BlocProvider<PhotosCubit>(create: (_) => GetIt.I<PhotosCubit>()),
      ],
      child: MaterialApp(
        title: 'Sync API Demo',
        theme: ThemeData(
          colorScheme: ColorScheme.fromSeed(seedColor: Colors.deepPurple),
        ),
        home: const MainPage(),
      ),
    );
  }
}
