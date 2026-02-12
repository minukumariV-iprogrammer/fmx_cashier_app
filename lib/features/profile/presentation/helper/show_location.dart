import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../profile/presentation/bloc/location_selection/location_selection_bloc.dart';
import '../../domain/entities/city_entity.dart';
import '../cubit/city_loader_cubit.dart';
import '../widgets/location_sheet_content.dart';

class ShowLocation {
  static Future<void> showLocationSheet({
    required BuildContext context,
    required bool isDismissible,
    required Future<void> Function(CityEntity selectedCity) onSave,
  }) async {
    await showModalBottomSheet<void>(
      context: context,
      isScrollControlled: true,
      isDismissible: isDismissible,
      enableDrag: false,
      backgroundColor: AppTheme.backgroundColor,
      barrierColor: Colors.black.withValues(alpha:0.1),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
      ),
      builder: (BuildContext sheetContext) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
        child: PopScope(
            canPop: isDismissible,
            onPopInvokedWithResult: (didPop, result) {
              if (didPop) {
                return;
              }
              ToastUtils.showErrorToast(message: "Please select city to continue");
            },
            child: MultiBlocProvider(
              providers: [
                BlocProvider<CityLoaderCubit>(
                  create: (_) => sl<CityLoaderCubit>()..fetchCities(),
                ),
                BlocProvider<LocationSelectionBloc>(
                  create: (_) => sl<LocationSelectionBloc>(),
                ),
              ],
              child: LocationSheetContent(
                onSave: onSave,

              ),
            ),
          ),
      ),
    );
  }
}