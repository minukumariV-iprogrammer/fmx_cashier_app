import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_html/flutter_html.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../cubit/app_inti_cubit.dart';

void showTermsAndPrivacyBottomSheet(BuildContext context) {
  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black.withValues(alpha:0.1),
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20.r)), // Responsive radius
    ),
    builder: (BuildContext context) => BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
      child:  BlocProvider(
  create: (context) => sl<AppIntiCubit>()..getAppInitData(),
  child: const TermsAndPrivacySheetContent(),
)),
  );
}

class TermsAndPrivacySheetContent extends StatelessWidget {
  const TermsAndPrivacySheetContent({super.key});

  @override
  Widget build(BuildContext context) => FractionallySizedBox(
      heightFactor: 0.60,
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
        ),
        padding: EdgeInsets.symmetric(horizontal: 24.w, vertical: 12.h),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: <Widget>[
            Container(
              width: 114.w,
              height: 4.h,
              margin: EdgeInsets.symmetric(vertical: 8.h),
              decoration: BoxDecoration(
                color: AppTheme.textBlack,
                borderRadius: BorderRadius.circular(10.r),
              ),
            ),
            SizedBox(height: 10.h),
            Text(
              'Terms & Conditions and Privacy Policy',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.labelSmall?.copyWith(
                fontSize: 14.sp,
                fontWeight: FontWeight.w700,
                color: AppTheme.textBlack,
              ),
            ),
            SizedBox(height: 10.h),
            BlocBuilder<AppIntiCubit, AppIntiState>(
            builder: (context, state) {
              if(state is AppIntiLoading){
                return const Center(child: CircularProgressIndicator());
              }else if(state is AppIntiSuccess){
                return Expanded(
                  child: SingleChildScrollView(
                    physics: const BouncingScrollPhysics(),
                    child: Html(
                      data: state.appInitEntity.termAndConditionsUrl,
                      style: {
                        "body": Style(
                            color: AppTheme.greyText,
                            fontSize: FontSize(12.sp),
                            fontWeight: FontWeight.w400,
                            margin: Margins.zero,
                            textAlign: TextAlign.justify,
                            padding: HtmlPaddings.zero,
                            width: Width.auto()
                        ),
                      },
                    ),
                  ),
                );
              }else {
                return const SizedBox.shrink();
              }

            },
          ),
            SizedBox(height: 10.h), // Some padding at the bottom
          ],
        ),
      ),
    );
}