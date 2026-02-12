import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/user_profile.dart';
import '../bloc/profile/profile_bloc.dart';
import '../widgets/profile_bottom_sheet.dart';

class ShowProfileBottomSheet {
  static Future<void> showProfileBottomSheetSheet({
    required BuildContext context,
    required Future<void> Function(UserProfile userProfile) onSave,
    String? preselectedCityId,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: AppTheme.backgroundColor,
      barrierColor: Colors.black.withValues(alpha:0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (BuildContext sheetContext) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
        child: PopScope(
            canPop: false,
            onPopInvokedWithResult: (didPop, result) {
              if (didPop) {
                return;
              }
            },
            child: MultiBlocProvider(
              providers: [
                BlocProvider<ProfileBloc>(
                  create: (_) => sl<ProfileBloc>(),
                ),
              ],
              child: ProfileBottomSheetContent(
                onSave: onSave,
              ),
            ),
          ),
      ),
    );
  }
}