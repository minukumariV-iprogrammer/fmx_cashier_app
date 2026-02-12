import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:image_picker/image_picker.dart';
import 'package:path/path.dart' as path;
import 'package:permission_handler/permission_handler.dart';

import '../../../constants/shared_preference_keys.dart';
import '../../../di/service_locator.dart';
import '../../../usecase/read_secure_data_usecase.dart';
import '../../../utils/toast_utils.dart';
import '../data/model/upload_file.dart';
import 'bloc/image_uploader_bloc.dart';
import 'bloc/image_uploader_event.dart';
import 'image_picker_function.dart';

enum ImageUploadType {
  profile,
  aadhaar,
  pan,
  work,
  testimonial,
  product,
  classifiedProfile
}

class ImagePickerBottomSheet extends StatelessWidget {
  final String s3BucketPath;
  final ImageUploadType imageType;
  final double? sizeLimitInMB;
  final bool allowMultiple;

  ImagePickerBottomSheet({
    required this.s3BucketPath, required this.imageType, super.key,
    this.sizeLimitInMB = 10.0,
    this.allowMultiple = false
  });

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewPadding.bottom),
      child: Container(
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.only(
            topLeft: Radius.circular(25),
            topRight: Radius.circular(25),
          ),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Handle bar
            Container(
              margin: const EdgeInsets.symmetric(vertical: 12),
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),

            // Title
            Padding(
              padding: const EdgeInsets.only(bottom: 20, top: 8),
              child: Text(
                'Select Image',
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.w600,
                  color: Colors.grey[800],
                ),
              ),
            ),

            // Options
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  Expanded(
                    child: _buildOption(
                      context,
                      icon: Icons.camera_alt,
                      label: 'Camera',
                      color: const Color(0xFF6C63FF),
                      onTap: () => _pickImage(context, ImageSource.camera),
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: _buildOption(
                      context,
                      icon: Icons.photo_library,
                      label: 'Gallery',
                      color: const Color(0xFF26C6DA),
                      onTap: () => _pickImage(context, ImageSource.gallery),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],
        ),
      ),
    );

  Widget _buildOption(
      BuildContext context, {
        required IconData icon,
        required String label,
        required Color color,
        required VoidCallback onTap,
      }) => GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: color.withAlpha(25),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: color.withAlpha(51)),
        ),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: color.withAlpha(100),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ],
              ),
              child: Icon(icon, color: Colors.white, size: 28),
            ),
            const SizedBox(height: 12),
            Text(
              label,
              style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w600,
                color: color,
              ),
            ),
          ],
        ),
      ),
    );

  Future<void> _pickImage(BuildContext context, ImageSource source) async {
    final picker = ImagePicker();
    
    // Use a local variable to check if the widget is still mounted.
    final isMounted = context.mounted;

    debugPrint("---------------------------------------------");
    debugPrint("Attempting to pick image from $source");

    // Handle camera permission
    if (source == ImageSource.camera) {
      final permission = Permission.camera;
      debugPrint("Requesting permission: $permission");
      
      final status = await permission.request();
      debugPrint("Permission status received: $status");

      if (status.isGranted) {
        debugPrint("Camera permission granted. Proceeding with image processing.");
        if (isMounted) {
          await _processImage(context, picker, source);
        }
      } else if (status.isPermanentlyDenied) {
        debugPrint("Camera permission is permanently denied. Opening app settings.");
        if (isMounted) {
          ToastUtils.showErrorToast(
            message: "Camera permission is required. Please enable it in Settings.",
          );
          await openAppSettings();
        }
      } else if (status.isDenied) {
        debugPrint("Camera permission was denied (but not permanently).");
        if (isMounted) {
          ToastUtils.showErrorToast(
            message: "Camera permission was denied. Please try again.",
          );
        }
      } else {
        debugPrint("Unhandled camera permission status: $status");
        if (isMounted) {
          ToastUtils.showErrorToast(
            message: "Could not get camera permission.",
          );
        }
      }
    } else {
      // Handle gallery/photos permission
      // On Android 12+, Permission.photos should automatically map to the correct permission
      // (READ_MEDIA_IMAGES for Android 13+, READ_EXTERNAL_STORAGE for Android 12)
      Permission permission = Permission.photos;
      
      debugPrint("Requesting permission: $permission");
      
      // Check current status first
      final currentStatus = await permission.status;
      debugPrint("Current permission status: $currentStatus");
      
      PermissionStatus status;
      
      if (currentStatus.isGranted || currentStatus.isLimited) {
        // Permission already granted, proceed
        status = currentStatus;
        debugPrint("Permission already granted, proceeding without request.");
      } else {
        // Request permission
        status = await permission.request();
        debugPrint("Permission status after request: $status");
      }

      if (status.isGranted || status.isLimited) {
        debugPrint("Gallery permission granted. Proceeding with image processing.");
        if (isMounted) {
          await _processImage(context, picker, source);
        }
      } else if (status.isPermanentlyDenied) {
        debugPrint("Gallery permission is permanently denied. Opening app settings.");
        if (isMounted) {
          ToastUtils.showErrorToast(
            message: "Gallery permission is required. Please enable it in Settings.",
          );
          await openAppSettings();
        }
      } else if (status.isDenied) {
        debugPrint("Gallery permission was denied (but not permanently).");
        // On some Android versions, image_picker might still work without explicit permission
        // Try to proceed anyway - image_picker will handle it
        if (isMounted) {
          try {
            await _processImage(context, picker, source);
          } catch (e) {
            debugPrint("Error accessing gallery: $e");
            ToastUtils.showErrorToast(
              message: "Gallery permission was denied. Please try again.",
            );
          }
        }
      } else {
        debugPrint("Unhandled gallery permission status: $status");
        // Try to proceed anyway - image_picker might handle permissions internally
        if (isMounted) {
          try {
            await _processImage(context, picker, source);
          } catch (e) {
            debugPrint("Error accessing gallery: $e");
            ToastUtils.showErrorToast(
              message: "Could not access gallery. Please check permissions in Settings.",
            );
          }
        }
      }
    }
    debugPrint("---------------------------------------------");
  }

  /// Extracts image processing logic into a separate function for clarity.
  /*Future<void> _processImage(BuildContext context, ImagePicker picker, ImageSource source) async {
    // Use a local variable to check if the widget is still mounted.
    final isMounted = context.mounted;

    try {
      final image = await picker.pickImage(source: source);
      if (image == null) {
        debugPrint("User canceled the image picker.");
        return;
      }

      if (!isMounted) return;

      final croppedImage = await ImagePickerFunc.cropImage(
        image,
        isProfile: imageType == ImageUploadType.profile,
      );
      if (croppedImage == null) {
        debugPrint("User canceled the image cropper.");
        return;
      }

      final cropperFile = File(croppedImage.path);
      final bytes = await cropperFile.length();
      final sizeInMB = bytes / (1024 * 1024);

      if (sizeInMB > (sizeLimitInMB ?? 10.0)) {
        if (context.mounted) {
          context.pop();
          ToastUtils.showErrorToast(message: "Image size exceeds ${sizeLimitInMB ?? 10.0} MB");
        }
        return;
      }

      final timestamp = DateTime.now().millisecondsSinceEpoch;
      final originalName = path.basenameWithoutExtension(croppedImage.path);
      final extension = path.extension(croppedImage.path);
      final newFileName = '${originalName}_$timestamp$extension';

      if (!context.mounted) return;
      final readData = sl.get<ReadSecureDataUseCase>();
      final userId = await readData(key: SharedPreferenceKeys.userId);

      final file = UploadFile(
        fileName: newFileName,
        filePath: "$s3BucketPath/${(userId ?? "unknown_user")}",
        extension: extension,
        fullImagePath: croppedImage.path,
      );

      if (context.mounted) {
        context.read<ImageUploadBloc>().add(
          UploadImageRequested(file, imageType),
        );
        context.pop(); // Pop after adding to BLoC
      }
    } catch (e) {
      debugPrint("Error in _processImage: $e");
      if (context.mounted) {
        ToastUtils.showErrorToast(message: "Error processing image: $e");
      }
    }
  }*/

  Future<void> _processImage(BuildContext context, ImagePicker picker, ImageSource source) async {
    final bloc = context.read<ImageUploadBloc>();
    final remainingSlots = ImageUploadBloc.maxImages - bloc.uploadedCount;

    if (remainingSlots <= 0) {
      ToastUtils.showErrorToast(
        message: "You can upload a maximum of ${ImageUploadBloc.maxImages} images.",
      );
      return;
    }

    try {
      if (source == ImageSource.gallery) {
        if (allowMultiple) {
          // Multiple selection
          final List<XFile> images = await picker.pickMultiImage();
          if (images.isEmpty) return;

          if (images.length > remainingSlots) {
            ToastUtils.showErrorToast(
              message: "You can select only $remainingSlots more image${remainingSlots > 1 ? 's' : ''}.",
            );
          }

          final allowedImages = images.take(remainingSlots);
          for (final image in allowedImages) {
            await _handleSingleImage(context, image);
          }
        } else {
          // Single selection
          final XFile? image = await picker.pickImage(source: source);
          if (image == null) return;
          await _handleSingleImage(context, image);
        }

        if (context.mounted) context.pop();
      } else {
        // Camera
        final XFile? image = await picker.pickImage(source: source);
        if (image == null) return;
        await _handleSingleImage(context, image);

        if (context.mounted) context.pop();
      }
    } catch (e) {
      debugPrint("Error: $e");
      ToastUtils.showErrorToast(message: "Error selecting images.");
    }
  }

  Future<void> _handleSingleImage(
      BuildContext context,
      XFile image,
      ) async {
    final croppedImage = await ImagePickerFunc.cropImage(
      image,
      isProfile: imageType == ImageUploadType.profile,
    );

    if (croppedImage == null) {
      debugPrint("User canceled cropper.");
      return;
    }

    final file = File(croppedImage.path);
    final bytes = await file.length();
    final sizeInMB = bytes / (1024 * 1024);

    if (sizeInMB > (sizeLimitInMB ?? 10.0)) {
      ToastUtils.showErrorToast(
        message: "Image size exceeds ${sizeLimitInMB ?? 10.0} MB",
      );
      return;
    }

    final timestamp = DateTime.now().millisecondsSinceEpoch;
    final originalName = path.basenameWithoutExtension(croppedImage.path);
    final extension = path.extension(croppedImage.path);
    final newFileName = '${originalName}_$timestamp$extension';

    final readData = sl.get<ReadSecureDataUseCase>();
    final userId = await readData(key: SharedPreferenceKeys.userId);

    final uploadFile = UploadFile(
      fileName: newFileName,
      filePath: "$s3BucketPath/${userId ?? "unknown_user"}",
      extension: extension,
      fullImagePath: croppedImage.path,
    );

    context.read<ImageUploadBloc>().add(
      UploadImageRequested(uploadFile, imageType),
    );
  }

}

