import 'package:syncapi/src/data/model/photo_model.dart';
import 'package:syncapi/src/data/model/post_model.dart';
import 'package:syncapi/src/data/model/todo_model.dart';

abstract class AppRepository {

  Future<List<TodoResponse>> fetchTodos();
  Future<List<PostResponse>> fetchPosts();
  Future<List<PhotoResponse>> fetchPhotos();
}