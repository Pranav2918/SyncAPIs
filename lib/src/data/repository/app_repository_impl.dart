import 'package:syncapi/src/data/model/photo_model.dart';
import 'package:syncapi/src/data/model/post_model.dart';
import 'package:syncapi/src/data/model/todo_model.dart';
import 'package:syncapi/src/domain/network/dio_helper.dart';
import 'package:syncapi/src/domain/repository/app_repository.dart';

class AppRepositoryImpl implements AppRepository {
  final DioHelper _dioHelper = DioHelper(
    baseUrl: "https://jsonplaceholder.typicode.com",
  );

  @override
  Future<List<TodoResponse>> fetchTodos() async {
    final data = await _dioHelper.get("/todos");
    return (data as List).map((e) => TodoResponse.fromJson(e)).toList();
  }

  @override
  Future<List<PostResponse>> fetchPosts() async {
    final data = await _dioHelper.get("/posts");
    return (data as List).map((e) => PostResponse.fromJson(e)).toList();
  }

  @override
  Future<List<PhotoResponse>> fetchPhotos() async {
    final data = await _dioHelper.get("/photos");
    return (data as List).map((e) => PhotoResponse.fromJson(e)).toList();
  }
}
