import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncapi/src/data/model/photo_model.dart';
import 'package:syncapi/src/data/model/post_model.dart';
import 'package:syncapi/src/data/model/todo_model.dart';
import 'package:syncapi/src/presentation/cubit/photos_cubit/photos_cubit.dart';
import 'package:syncapi/src/presentation/cubit/post_cubit/post_cubit.dart';
import 'package:syncapi/src/presentation/cubit/todos_cubit/todos_cubit.dart';
import 'package:syncapi/src/presentation/cubit/todos_cubit/todos_state.dart';
import 'package:syncapi/src/presentation/cubit/post_cubit/post_state.dart';
import 'package:syncapi/src/presentation/cubit/photos_cubit/photos_state.dart';

class MainPage extends StatefulWidget {
  const MainPage({super.key});

  @override
  State<MainPage> createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  late final PostCubit postCubit;
  late final PhotosCubit photosCubit;
  late final TodosCubit todosCubit;

  String status = 'Idle';
  bool _loading = false;
  bool _todosLoaded = false;
  bool _postsLoaded = false;
  bool _photosLoaded = false;

  List<TodoResponse> todos = [];
  List<PostResponse> posts = [];
  List<PhotoResponse> photos = [];

  @override
  void initState() {
    super.initState();
    // Delay until after first frame so context.read() can find providers.
    todosCubit = context.read<TodosCubit>();
    postCubit = context.read<PostCubit>();
    photosCubit = context.read<PhotosCubit>();
    // Kick off fetching; listeners below will update UI when each cubit loads.
    setState(() {
      _loading = true;
      status = 'Fetching...';
    });
    todosCubit.fetchTodos();
    postCubit.fetchPosts();
    photosCubit.fetchPhotos();
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<TodosCubit, dynamic>(
          listener: (context, state) {
            if (state is TodoLoadedState) {
              _todosLoaded = true;
              todos = state.todos;
            }
            if (state is TodoErrorState) {
              setState(() {
                status = 'Error: ${state.message}';
                _loading = false;
              });
              return;
            }
            _checkAllLoaded();
          },
        ),
        BlocListener<PostCubit, dynamic>(
          listener: (context, state) {
            if (state is PostLoadedState) {
              _postsLoaded = true;
              posts = state.posts;
            }
            if (state is PostErrorState) {
              setState(() {
                status = 'Error: ${state.message}';
                _loading = false;
              });
              return;
            }
            _checkAllLoaded();
          },
        ),
        BlocListener<PhotosCubit, dynamic>(
          listener: (context, state) {
            if (state is PhotosLoadedState) {
              _photosLoaded = true;
              photos = state.photos;
            }
            if (state is PhotosErrorState) {
              setState(() {
                status = 'Error: ${state.message}';
                _loading = false;
              });
              return;
            }
            _checkAllLoaded();
          },
        ),
      ],
      child: Scaffold(
        appBar: AppBar(title: const Text('Sync API')),
        body: Center(
          child: _loading
              ? Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    CircularProgressIndicator(),
                    SizedBox(height: 12),
                    Text('Fetching data...'),
                  ],
                )
              : ListView.builder(
                  itemCount: posts.length,
                  itemBuilder: (context, index) {
                    return ListTile(
                      title: Text(posts[index].title),
                      subtitle: Text(todos[index].title),
                      leading: Container(
                        width: 50,
                        height: 50,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          shape: BoxShape.circle,
                        ),
                        child: Center(child: Text(photos[index].id.toString())),
                      ),
                    );
                  },
                ),
        ),
      ),
    );
  }

  void _checkAllLoaded() {
    if (_todosLoaded && _postsLoaded && _photosLoaded) {
      setState(() {
        status = 'Data Fetched';
        _loading = false;
      });
    }
  }
}
