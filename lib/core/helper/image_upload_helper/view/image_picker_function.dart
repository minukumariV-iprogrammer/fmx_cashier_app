import 'dart:io';

import 'package:flutter/material.dart';
import 'package:image_cropper/image_cropper.dart';
import 'package:image_picker/image_picker.dart';

import '../../../theme/app_theme.dart'; // Assuming this is your app's theme.

/// A utility class for handling image picking and cropping functionalities.
class ImagePickerFunc {
  /// Crops the given image file [image].
  ///
  /// This method uses the `image_cropper` package to allow the user to crop the selected image.
  /// For profile images ([isProfile] = true), it uses circular cropping.
  /// For other images ([isProfile] = false), it enforces a square aspect ratio.
  /// Applies specific UI settings for Android and iOS.
  ///
  /// The cropped image is compressed to JPG format with 100% quality.
  ///
  /// Returns a [CroppedFile] if the cropping is successful and the resulting file size is
  /// within the 20MB limit and not zero. Otherwise, returns `null`.
  ///
  /// Returns `null` if the input [image] is `null` or if the user cancels the cropping operation.
  ///
  /// [isProfile] - If true, uses circular cropping (for profile images). If false, uses square cropping.
  static Future<CroppedFile?> cropImage(XFile? image, {bool isProfile = false}) async {
    // Check if an image file was provided.
    if (image != null) {
      // Build platform-specific UI settings
      final List<PlatformUiSettings> uiSettingsList = [];
      
      // Android specific UI settings for the cropper.
      if (Platform.isAndroid) {
        uiSettingsList.add(
          AndroidUiSettings(
            toolbarTitle: 'Cropper',
            // Title of the cropper toolbar.
            toolbarColor: AppTheme.primaryColor,
            // Toolbar background color.
            toolbarWidgetColor: Colors.white,
            // Color of toolbar icons and text.
            statusBarColor: AppTheme.primaryColor,
            // Status bar color.
            initAspectRatio: CropAspectRatioPreset.square,
            // Initial aspect ratio (square for both circular and square crops).
            lockAspectRatio: true,
            // Lock the aspect ratio to the initial setting.
            activeControlsWidgetColor: AppTheme.primaryColor,
            // Color of active cropper controls.
            hideBottomControls: true, // Hide bottom control bar.
            // cropStyle: isProfile ? CropStyle.circle : CropStyle.rectangle, // Circular for profile, rectangle for others.
          ),
        );
      }
      
      // iOS specific UI settings for the cropper.
      if (Platform.isIOS) {
        uiSettingsList.add(
          IOSUiSettings(
            title: 'Cropper',
            // Title displayed in the cropper UI.
            resetButtonHidden: true,
            // Hide the reset button.
            rotateButtonsHidden: true,
            // Hide rotate buttons.
            aspectRatioPickerButtonHidden: true, // Hide the aspect ratio picker button.
            // aspectRatioPresets: [
            //   CropAspectRatioPreset.square,
            // ],
            aspectRatioLockEnabled: true, // Lock aspect ratio.
            aspectRatioLockDimensionSwapEnabled: false, // Disable dimension swap.
            // cropStyle: isProfile ? CropStyle.circle : CropStyle.rectangle, // Circular for profile, rectangle for others on iOS.
          ),
        );
      }
      
      // Attempt to crop the image.
      final croppedFileTemp = await ImageCropper().cropImage(
        sourcePath: image.path, // The path of the image to crop.
        compressQuality: 100, // Set compression quality to maximum.
        uiSettings: uiSettingsList,
      );

      // Check if the cropping operation was successful and returned a file.
      if (croppedFileTemp != null) {
        final file = File(croppedFileTemp
            .path); // Create a File object from the cropped path.
        // Read the file size in bytes.
        final sizeInBytes = file
            .readAsBytesSync()
            .lengthInBytes;
        // Convert the size to megabytes.
        final sizeInMb = sizeInBytes / (1024 * 1024);

        // Validate the file size.
        if (sizeInMb > 20 ||
            sizeInMb == 0.0) { // Using 0.0 for clarity instead of 00
          // If the file is too large or empty, return null.
          return null;
        } else {
          // If the file size is valid, return the cropped file.
          return croppedFileTemp;
        }
      } else {
        // User cancelled cropping or cropping failed, return null.
        return null;
      }
    }
    // If no initial image was provided, return null.
    return null;
  }
}