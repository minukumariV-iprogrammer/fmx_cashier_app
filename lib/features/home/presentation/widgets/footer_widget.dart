import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../../../../core/theme/app_theme.dart';

class AppFooter extends StatefulWidget {
  const AppFooter({super.key});

  @override
  State<AppFooter> createState() => _AppFooterState();


}

class _AppFooterState extends State<AppFooter> {
  late String _appVersion = '';

  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      color: const Color(0xFFF2F2F2),
      padding: EdgeInsets.only(top: 12.h,bottom: MediaQuery.viewPaddingOf(context).bottom),
      child: Column(
        children: [
          _buildTopSection(),
          SizedBox(height: 16.h),
          _buildMiddleSection(),
          SizedBox(height: 16.h),
          _buildBottomSection(),
          SizedBox(height: 10.h),
        ],
      ),
    );

  @override
  void initState() {
    super.initState();
    _initPackageInfo();
  }

  Future<void> _initPackageInfo() async {
    final packageInfo = await PackageInfo.fromPlatform();
    setState(() {
      _appVersion = "App Version ${packageInfo.version}";
    });
  }

  Widget _buildTopSection() => Padding(
    padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Column(
            children: [
              Image.asset(
                'assets/images/logo_with_bg_white.webp',
                height: 42.h,
                width: 42.w,
              ),

              Image.asset(
                'assets/images/faydamx.webp',
                height: 10.67.h,  // Added .h for consistency
                width: 45.w,
              ),
            ],
          ),
          SizedBox(width: 20.w,),
          Image.asset(
            'assets/images/bachat_text.webp',
            height: 73.h,
            width: 120.43.w,
          ),

        ],
      ),
    );

  Widget _buildMiddleSection() => Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Image.asset(
            'assets/images/bharat_image.webp',
            height: 40.h,
            width: 97.w,
          ),
          SizedBox(width: 15.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "with the vision of",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  
                  color: AppTheme.black,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              Text(
                "#Vocal for Local",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  color: AppTheme.black,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ],
          ),
          SizedBox(width: 21.5.w),
          Image.asset(
            'assets/images/make_in_india.webp',
            height: 40.h,
            width: 88.w,
          ),
        ],
      ),
    );

  Widget _buildBottomSection() => Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w,),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "© Powered by",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.greyText,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                "Suvihim Innovations Pvt. Ltd.",
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  
                  color: AppTheme.greyText,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
          Row(
            children: [
              Text(
                _appVersion,
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.greyText,
                  fontSize: 8.sp,
                  fontWeight: FontWeight.w400,
                ),
              ),
              SizedBox(width: 6.w),
              Image.asset(
                'assets/images/indian_flag.webp',
                height: 16.h,
                width: 24.w,
              ),

            ],
          ),
        ],
      ),
    );
}