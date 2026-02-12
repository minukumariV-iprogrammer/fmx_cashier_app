// lib/utils/dialog_utils.dart

import 'dart:ui'; // Required for ImageFilter.blur

import 'package:flutter/material.dart';

/// A utility class for showing custom dialogs.
class DialogUtils {
  // Private constructor to prevent instantiation
  DialogUtils._();

  /// Shows a general dialog with a blurred background and custom fade/scale transitions.
  ///
  /// [context]: The BuildContext from which to launch the dialog.
  /// [contentWidget]: The widget to display as the dialog's content.
  /// [barrierDismissible]: Whether the dialog can be dismissed by tapping the barrier. Defaults to true.
  /// [barrierColor]: The color of the barrier. Defaults to black with 30% opacity.
  /// [transitionDuration]: The duration of the dialog's entrance and exit animations. Defaults to 250ms.
  /// [blurBackground]: Whether to apply a blur effect to the background. Defaults to true.
  /// [sigmaX]: The standard deviation of the Gaussian kernel for blurring in the X direction. Defaults to 5.0.
  /// [sigmaY]: The standard deviation of the Gaussian kernel for blurring in the Y direction. Defaults to 5.0.
  /// [customBarrierLabel]: A custom semantic label for the barrier. If null, uses MaterialLocalizations.
  ///
  /// Returns a Future that completes to a value of type [T] when the dialog is dismissed.
  static Future<T?> showCustomBlurredDialog<T>({
    required BuildContext context,
    required Widget contentWidget,
    bool barrierDismissible = true,
    Color? barrierColor,
    Duration transitionDuration = const Duration(milliseconds: 250),
    bool blurBackground = true,
    double sigmaX = 5.0,
    double sigmaY = 5.0,
    String? customBarrierLabel,
  }) {
    final effectiveBarrierColor = barrierColor ?? Colors.black.withValues(alpha:0.3);
    final effectiveBarrierLabel = customBarrierLabel ?? MaterialLocalizations
        .of(context)
        .modalBarrierDismissLabel;

    return showGeneralDialog<T>(
      context: context,
      barrierDismissible: barrierDismissible,
      barrierLabel: effectiveBarrierLabel,
      barrierColor: effectiveBarrierColor,
      transitionDuration: transitionDuration,
      pageBuilder: (BuildContext buildContext, Animation<double> animation,
          Animation<double> secondaryAnimation) {
        Widget dialogPage;

        if (blurBackground) {
          dialogPage = Stack(
            children: <Widget>[
              Positioned.fill(
                child: BackdropFilter(
                  filter: ImageFilter.blur(sigmaX: sigmaX, sigmaY: sigmaY),
                  child: Container(
                    color: Colors.transparent,
                  ),
                ),
              ),
              Center(
                child: contentWidget,
              ),
            ],
          );
        } else {
          dialogPage = Center(
            child: contentWidget,
          );
        }
        // Wrap with Material to ensure theming and text directionality are available
        return Material(
          type: MaterialType.transparency,
          child: dialogPage,
        );
      },
      transitionBuilder: (context, animation, secondaryAnimation, child) => FadeTransition(
          opacity: CurvedAnimation(parent: animation, curve: Curves.easeOut),
          child: ScaleTransition(
            scale: Tween<double>(begin: 0.95, end: 1.0).animate(
              CurvedAnimation(parent: animation, curve: Curves.easeOut),
            ),
            child: child,
          ),
        ),
    );
  }
}