import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_theme.dart';
import '../../../onboarding/presentation/screens/help_support_sheet.dart';

class NeedHelpCard extends StatelessWidget {
  const NeedHelpCard({super.key});

  void _showHelpSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha:0.1),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
        child: const HelpSupportSheet(),
      ),
    );
  }


  @override
  Widget build(BuildContext context) => InkWell(
      onTap:() => _showHelpSheet(context),
      child: SizedBox(
        height: 80.h,
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Positioned(
              top: 12.h,
              left: 17.w,
              right: 16.w,
              child: Container(
                height: 64.h,
                padding: EdgeInsets.only(left: 60.w, right: 16.w),
                decoration: BoxDecoration(
                  image: const DecorationImage(
                    image: AssetImage('assets/images/note_background.webp'),
                    fit: BoxFit.cover,
                  ),
                  borderRadius: BorderRadius.circular(10.r),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Padding(
                      padding: EdgeInsets.only(left: 14.w),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            "Need Help?",
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppTheme.white,
                              fontSize: 16.sp,
                              fontWeight: FontWeight.w600,

                            ),
                          ),
                          SizedBox(height: 4.h),
                          Text(
                            "Check FAQs or connect with experts",
                            style: Theme.of(context).textTheme.labelLarge?.copyWith(
                              color: AppTheme.white,
                              fontSize: 9.sp,
                              fontWeight: FontWeight.w500,

                            ),
                          ),
                        ],
                      ),
                    ),
                    Container(
                      height: 30.w,
                      width: 30.w,
                      decoration: const BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                      ),
                      child: Center(
                        child: Image.asset(
                          'assets/images/right_arrow.webp',
                          height: 16.h,
                          width: 16.w,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            Positioned(
              top: 3,
              left: 24,
              child: Image.asset(
                'assets/images/note.webp',
                height: 70.h,
                width: 70.w,
              ),
            ),
          ],
        ),
      ),
    );
}
