import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../bloc/login/login_bloc.dart';
import '../enums/referral_validation_status.dart';


class ReferralSuffixIcon extends StatelessWidget {
  final LoginState state;
  const ReferralSuffixIcon({required this.state, super.key});

  @override
  Widget build(BuildContext context) {
    switch (state.referralCodeStatus) {
      case ReferralValidationStatus.loading:
        return Container(
          padding: EdgeInsets.all(10.w),
          width: 20.w,
          height: 20.w,
          child: CircularProgressIndicator(
            strokeWidth: 2.0,
            color: Theme.of(context).primaryColor,
          ),
        );
      case ReferralValidationStatus.valid:
        return Icon(Icons.check_circle, color: AppTheme.primaryColor, size: 20.sp);
      case ReferralValidationStatus.invalid:
      case ReferralValidationStatus.apiError: // Grouping apiError with invalid for icon
        return Icon(Icons.cancel, color: Colors.red, size: 20.sp);
      case ReferralValidationStatus.initial:
        return const SizedBox.shrink();
    }
  }
}



