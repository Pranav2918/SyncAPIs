import 'package:syncapi/src/data/model/todo_model.dart';

abstract class TodosState {}

class TodosInitialState extends TodosState {}

class TodoLoadingState extends TodosState {}

class TodoLoadedState extends TodosState {
  final List<TodoResponse> todos;

  TodoLoadedState({required this.todos});
}

class TodoErrorState extends TodosState {
  final String message;

  TodoErrorState({required this.message});
}
