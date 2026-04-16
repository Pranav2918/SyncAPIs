import 'package:syncapi/src/data/model/post_model.dart';

abstract class PostState {}

class PostInitialState extends PostState {}

class PostLoadingState extends PostState {}

class PostLoadedState extends PostState {
  final List<PostResponse> posts;

  PostLoadedState({required this.posts});
}

class PostErrorState extends PostState {
  final String message;

  PostErrorState({required this.message});
}
