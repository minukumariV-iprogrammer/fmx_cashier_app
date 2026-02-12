import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../screens/spin_the_wheel_screen.dart';

class SpinWheelDialog extends StatelessWidget {
  final VoidCallback? onDismiss;

  final String? spinConfigId;

  const SpinWheelDialog({
    super.key,
    this.onDismiss,
    this.spinConfigId,
  });

  Future<void> _markDialogAsDismissed() async {
    if (spinConfigId != null && spinConfigId!.isNotEmpty) {
      final saveData = sl<SaveSecureDataUseCase>();
      await saveData(
        key: SharedPreferenceKeys.spinDialogDismissed(spinConfigId!),
        value: 'true',
      );
    }
  }

  @override
  Widget build(BuildContext context) => Dialog(
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(20.r),
      ),
      elevation: 0,
      backgroundColor: Colors.transparent,
      child: _buildDialogContent(context),
    );

  Widget _buildDialogContent(BuildContext context) => Stack(
      children: <Widget>[
        Container(
          padding: EdgeInsets.only(top: 30.h, bottom: 24.h, left: 24.w, right: 24.w),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20.r),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Image.asset(
                'assets/images/wheel_fortune.webp',
                height: 108.h,
                width: 108.w,
                errorBuilder: (context, error, stackTrace) => Icon(Icons.error, size: 108.h),
              ),
              SizedBox(height: 24.h),
              Text(
                'Spin the Wheel',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.w600,
                  fontSize: 14.sp,
                  color: AppTheme.textBlack
                ),
              ),
              SizedBox(height: 12.h),
              Text(
                'It\'s spin time! Win more Fayda coins every week.',
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    fontWeight: FontWeight.w500,
                    fontSize: 12.sp,
                    color: AppTheme.textBlack
                ),
              ),
              SizedBox(height: 12.h),
              TextButton(
                onPressed: () async {
                  // Don't mark as dismissed here - let the spin bloc mark it
                  // when user actually spins the wheel
                  if (!context.mounted) return;
                  context.pop();
                  
                  await DialogUtils.showCustomBlurredDialog<String>(
                    context: context,
                    contentWidget: const SpinTheWheelDialogContent(),
                  );

                  if (!context.mounted) return;
                  await Future.delayed(const Duration(milliseconds: 6000));
                  onDismiss?.call();
                },
                child: Text(
                  'Lets go!',
                  style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                      color: AppTheme.primaryColor
                  ),
                ),
              ),
            ],
          ),
        ),

        Positioned(
          right: 5.w,
          top: 5.w,
          child: Transform.rotate(
            angle:  95,
            child: IconButton(
              icon: Icon(Icons.add_circle_outline_rounded, size: 24.r),
              color: AppTheme.black,
              onPressed: () async {
                await _markDialogAsDismissed();
                
                if (!context.mounted) return;
                context.pop();
                onDismiss?.call();
              },
            ),
          ),
        ),
      ],
    );
}