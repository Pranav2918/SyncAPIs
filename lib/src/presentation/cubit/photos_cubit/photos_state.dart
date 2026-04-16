import 'package:syncapi/src/data/model/photo_model.dart';

abstract class PhotosState {}

class PhotosInitialState extends PhotosState {}

class PhotosLoadingState extends PhotosState {}

class PhotosLoadedState extends PhotosState {
  final List<PhotoResponse> photos;

  PhotosLoadedState({required this.photos});
}

class PhotosErrorState extends PhotosState {
  final String message;

  PhotosErrorState({required this.message});
}
