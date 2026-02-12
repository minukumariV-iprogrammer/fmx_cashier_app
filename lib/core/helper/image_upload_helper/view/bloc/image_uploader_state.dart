import '../upload_image_bottom_sheet.dart';

abstract class ImageUploadState {}

class ImageUploadInitial extends ImageUploadState {}

class ImageUploadInProgress extends ImageUploadState {}

class ImageUploadSuccess extends ImageUploadState {
  final String imagePath;
  final ImageUploadType imageUploadType;

  ImageUploadSuccess(this.imagePath,this.imageUploadType);
}

class ImageUploadFailure extends ImageUploadState {
  final String error;
  final ImageUploadType imageUploadType;

  ImageUploadFailure(this.error,this.imageUploadType);
}
