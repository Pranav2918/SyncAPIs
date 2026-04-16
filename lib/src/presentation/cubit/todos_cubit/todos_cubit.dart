import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncapi/src/domain/repository/app_repository.dart';
import 'package:syncapi/src/presentation/cubit/todos_cubit/todos_state.dart';

class TodosCubit extends Cubit<TodosState> {
  final AppRepository repository;
  TodosCubit(this.repository) : super(TodosInitialState());

  Future<void> fetchTodos() async {
    emit(TodoLoadingState());
    try {
      final todos = await repository.fetchTodos();
      emit(TodoLoadedState(todos: todos));
    } catch (e) {
      emit(TodoErrorState(message: e.toString()));
    }
  }
}
