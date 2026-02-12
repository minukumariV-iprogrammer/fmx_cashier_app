import 'package:flutter_bloc/flutter_bloc.dart';

import '../../data/model/upload_file.dart';
import '../../domain/use_case/upload_image_use_case.dart';
import 'image_uploader_event.dart';
import 'image_uploader_state.dart';

/// Bloc responsible for managing the state of image uploads.
class ImageUploadBloc extends Bloc<ImageUploadEvent, ImageUploadState> {
  /// The use case for uploading images.
  final UploadImageUseCase useCase;
  static const int maxImages = 6;

  /// Track uploaded images
  final List<UploadFile> _uploadedFiles = [];

  /// Creates an [ImageUploadBloc].
  ///
  /// Requires an [UploadImageUseCase] to handle the actual image upload.
  ImageUploadBloc({required this.useCase}) : super(ImageUploadInitial()) {
    // Register the event handler for UploadImageRequested events.
    on<UploadImageRequested>(_onUploadImageRequested);
  }

  /// Handles the [UploadImageRequested] event.
  ///
  /// This method is called when an image upload is requested.
  /// It emits [ImageUploadInProgress] state, then attempts to upload the image
  /// using the [useCase].
  ///
  /// If the upload is successful, it emits [ImageUploadSuccess] with the image URL.
  /// If the upload fails, it emits [ImageUploadFailure] with an error message.
  Future<void> _onUploadImageRequested(UploadImageRequested event,
      Emitter<ImageUploadState> emit,) async {
    // Emit the in-progress state to notify UI.
    if (_uploadedFiles.length >= maxImages) {
      emit(ImageUploadFailure(
        "You can upload a maximum of $maxImages images",
        event.type,
      ));
      return;
    }

    emit(ImageUploadInProgress());
    try {
      // Attempt to upload the image using the use case.
      final data = await useCase.uploadImage(uploadFile: event.uploadFile);
      // Process the result of the upload attempt.
      data.fold((failure) {
        // If upload failed, emit a failure state with an error message and type.
        emit(ImageUploadFailure('Something Went Wrong', event.type));
      }, (success) {
        _uploadedFiles.add(event.uploadFile); // Track uploaded file
        // If upload was successful, emit a success state with the image URL and type.
        emit(ImageUploadSuccess('/$success', event.type));
      });
    } catch (e) {
      // If an unexpected error occurs, emit a failure state with the error message and type.
      emit(ImageUploadFailure(e.toString(), event.type));
    }
  }
  // Optional helper to get current uploaded count
  int get uploadedCount => _uploadedFiles.length;
}