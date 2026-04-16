import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncapi/src/domain/repository/app_repository.dart';
import 'package:syncapi/src/presentation/cubit/post_cubit/post_state.dart';

class PostCubit extends Cubit<PostState> {
  PostCubit(this.repository) : super(PostInitialState());

  final AppRepository repository;

  Future<void> fetchPosts() async {
    emit(PostLoadingState());
    try {
      final posts = await repository.fetchPosts();
      emit(PostLoadedState(posts: posts));
    } catch (e) {
      emit(PostErrorState(message: e.toString()));
    }
  }
}
