import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:fluttertoast/fluttertoast.dart';

class ToastUtils {
  ToastUtils._();

  static void showToast({
    required String message,
    Toast length = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.TOP,
    Color backgroundColor = Colors.black87, // A slightly less opaque black
    Color textColor = Colors.white,
    double? fontSize,
    int timeInSecForIosWeb = 1,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: length,
      gravity: gravity,
      timeInSecForIosWeb: timeInSecForIosWeb,
      backgroundColor: backgroundColor,
      textColor: textColor,
      fontSize: fontSize ?? 16.sp,
    );
  }

  // Example of a specialized toast, e.g., for errors
  static void showErrorToast({
    String? message,
    Toast length = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.TOP,
  }) {
    Fluttertoast.showToast(
      msg: message ?? "Something Went Wrong!!",
      toastLength: length,
      gravity: gravity,
      backgroundColor: Colors.redAccent.shade700,
      textColor: Colors.white,
      fontSize: 16.sp,
      timeInSecForIosWeb: 3,
    );
  }

  // Example of a specialized toast for success messages
  static void showSuccessToast({
    required String message,
    Toast length = Toast.LENGTH_SHORT,
    ToastGravity gravity = ToastGravity.TOP,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: length,
      gravity: gravity,
      backgroundColor: Colors.green.shade700, // Distinct success color
      textColor: Colors.white,
      fontSize: 16.sp,
    );
  }
}