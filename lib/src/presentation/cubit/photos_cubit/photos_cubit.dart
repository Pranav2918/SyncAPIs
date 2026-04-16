import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:syncapi/src/domain/repository/app_repository.dart';
import 'package:syncapi/src/presentation/cubit/photos_cubit/photos_state.dart';

class PhotosCubit extends Cubit<PhotosState> {
  final AppRepository repository;
  PhotosCubit(this.repository) : super(PhotosInitialState());

  Future<void> fetchPhotos() async {
    emit(PhotosLoadingState());
    try {
      final photos = await repository.fetchPhotos();
      emit(PhotosLoadedState(photos: photos));
    } catch (e) {
      emit(PhotosErrorState(message: e.toString()));
    }
  }
}
