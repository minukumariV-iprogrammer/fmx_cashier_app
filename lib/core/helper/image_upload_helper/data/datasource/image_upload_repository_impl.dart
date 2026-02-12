import 'dart:io';

import 'package:dio/dio.dart';

import '../../../../network/api_service.dart';
import '../../../../network/errors/exceptions.dart';
import '../../../../network/handle_api_call.dart';
import '../model/image_upload_request.dart';
import '../model/upload_file.dart';

/// Abstract data source for image upload operations.
///
/// Defines the contract for uploading images to a remote server.
abstract class ImageUploadRepositoryDataSource {
  /// Uploads an image file.
  ///
  /// Takes an [UploadFile] object containing details about the file to be uploaded.
  /// Returns a [Future] that completes with the URL or path of the uploaded image
  /// if successful.
  /// Throws an exception if the upload fails.
  Future<String> uploadImage(UploadFile uploadFile);
}

/// Implementation of [ImageUploadRepositoryDataSource] that uses an [ApiService]
/// and [Dio] for making network requests.
class UploadImageDataSourceImpl extends ImageUploadRepositoryDataSource {
  /// The API service used for making network calls (e.g., to get a presigned URL).
  final ApiService apiService;

  /// Dio client for making HTTP requests (e.g., PUT request to upload the file).
  final dio = Dio();

  /// Creates an [UploadImageDataSourceImpl].
  ///
  /// Requires an [ApiService] to interact with the backend API.
  UploadImageDataSourceImpl({
    required this.apiService,
  });

  /// Uploads an image by first getting a presigned URL and then PUTting the file
  /// to that URL.
  ///
  /// 1. Constructs the base path for the image on the server.
  /// 2. Creates an [ImageUploadPresignedRequest] with the base path.
  /// 3. Calls the `apiService` to get a presigned URL for the upload.
  /// 4. If a valid presigned URL is received:
  ///    a. Reads the image file as bytes.
  ///    b. Makes a PUT request using [Dio] to the presigned URL with the image bytes
  ///       and appropriate headers ('Content-Type': 'application/octet-stream').
  ///    c. If the PUT request is successful (status code 200), returns the `basePath`.
  ///    d. Otherwise, throws a [ServerException].
  /// 5. If getting the presigned URL fails or returns an invalid URL, throws a [ServerException].
  ///
  /// [uploadFile]: Contains the details of the file to be uploaded (file path, file name, full image path).
  ///
  /// Returns the `basePath` of the successfully uploaded image.
  /// Throws a [ServerException] if any step of the upload process fails.
  @override
  Future<String> uploadImage(UploadFile uploadFile,) async {
    // Construct the base path for the image on the server.
    // This path is likely used as the key for the object in the storage service.
    final basePath = "${uploadFile.filePath}/${uploadFile.fileName}";

    // Prepare the request to get a presigned URL.
    final request = ImageUploadPresignedRequest(
        key: basePath
    );

    // Call the API to get the presigned URL.
    // `handleApiCall` is presumably a utility function to manage API responses and errors.
    final response = await handleApiCall(apiService.getPresignedCall(request));

    // Check if the response contains a valid URL.
    if (response.data?.url != null &&
        response.data?.url?.isNotEmpty == true) {
      // Extract the presigned URL.
      final uploadPath = response.data?.url ?? "";
      try {
        // Perform the PUT request to upload the file to the presigned URL.
        final httpResponse = await dio.put(
            uploadPath,
            data: File(uploadFile.fullImagePath).readAsBytesSync(),
            // Read file bytes synchronously.
            options: Options(
                headers: {
                  // Set the content type for raw binary data.
                  'Content-Type': 'application/octet-stream',
                }
            )
        );

        // Check if the upload was successful.
        if (httpResponse.statusCode == 200) {
          // Return the base path if upload is successful.
          return basePath;
        } else {
          // Throw an exception if the upload HTTP status code is not 200.
          throw ServerException(message: 'Failed to upload Image');
        }
      } catch (e) {
        // Catch any errors during the PUT request (e.g., network issues, Dio errors).
        throw ServerException(message: 'Failed to upload Image $e');
      }
    } else {
      // Throw an exception if the presigned URL was not obtained or was invalid.
      throw ServerException(message: 'Failed to upload Image');
    }
  }
}