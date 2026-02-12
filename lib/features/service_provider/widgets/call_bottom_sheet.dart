import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../core/utils/dial_pad_mixin.dart';

Future<void> showCallBottomSheet(BuildContext context, String mobileNumber,String fromWhere) => showModalBottomSheet(
    context: context,
    constraints: const BoxConstraints(minWidth: double.infinity),
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)),
    ),
    builder: (_) => Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.of(context).padding.bottom),
        child: CallBottomSheet(mobileNumber: mobileNumber,fromWhere: fromWhere,),
      ),
  );

class CallBottomSheet extends StatelessWidget with DialPadLauncher{
  final String mobileNumber;
  final String fromWhere;

  const CallBottomSheet({required this.mobileNumber, required this.fromWhere, super.key});

  @override
  Widget build(BuildContext context) => Padding(
      padding: EdgeInsets.only(bottom: MediaQuery.of(context).viewInsets.bottom),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SizedBox(height: 16.h),
          Container(
            height: 4.h,
            width: 113.w,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(4.r),
              color: AppTheme.color4D4D4D,
            ),
          ),
          SizedBox(height: 16.h),
          Image.asset(AppAssets.call, width: 50.w, height: 50.h),
          SizedBox(height: 32.h),
          Text(
            fromWhere == 'service' ? 'Connect with Service provider' : fromWhere == "classified" ? 'Connect with Hiring Manager' : 'Call Now',
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 16.sp,
              fontWeight: FontWeight.w700,
            ),
          ),
          SizedBox(height: 32.h),
          Container(
            margin: EdgeInsets.symmetric(horizontal: 16.r),
            width: double.infinity,
            height: 56.h,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              border: Border.all(color: AppTheme.colorB2B2B2),
            ),
            child: Center(child: Text(mobileNumber)),
          ),
          SizedBox(height: 32.h),
          SizedBox(
            width: double.infinity,
            height: 40.h,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.r),
              child: ElevatedButton(
                onPressed: () {
                  openDialPad(mobileNumber);
                  Navigator.pop(context);
                },
                child: const Text('Call Now'),
              ),
            ),
          ),
          SizedBox(height: 30.h),
        ],
      ),
    );
}
