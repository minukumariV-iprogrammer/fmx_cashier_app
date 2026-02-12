import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/theme/app_theme.dart';
import 'vertical_dash_line_widget.dart';

class HowItWorksWidget extends StatefulWidget {
  final String title;
  final Widget? content;

  const HowItWorksWidget({
    super.key,
    this.title = "HOW FAYDAMX WORKS",
    this.content,
  });

  @override
  State<HowItWorksWidget> createState() => _HowItWorksWidgetState();
}

class _HowItWorksWidgetState extends State<HowItWorksWidget> {
  @override
  Widget build(BuildContext context) => Container(
      color: AppTheme.white,
      margin: EdgeInsets.only(left: 16.w, right: 16.w,bottom: 10.h),
      width: double.infinity,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            widget.title,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textPrimaryColor,
              fontSize: 12.sp,
              fontWeight: FontWeight.w500,
            ),
          ),
          SizedBox(height: 16.h),
          _rowContainer(
              title: "Share referral link with Friends!",
              description:
                  "Buy Smart. Sell Fast. lorem ipsum lorem ipsum lorem  isum. Stay Local.",
              assetPath: 'assets/images/cashback_magnet_image.webp'),
          Padding(
            padding: EdgeInsets.only(left: 10.w, top: 1.h),
            child: DashedLine(
              length: 31.h,
              dashLength: 2,
              dashSpace: 2,
            )
          ),
          _rowContainer(
              title: "You get 10% of your friend’s cashback",
              description: "Buy Smart. Sell Fast. Stay Local.",
              assetPath: 'assets/images/cashback_image.webp'),
          Padding(
            padding: EdgeInsets.only(left: 10.w, top: 1.h),
            child:DashedLine(
              length: 31.h,
              dashLength: 2,
              dashSpace: 2,
            )),
          _rowContainer(
              title: "Let your friends shop & get cashback!",
              description: "Buy Smart. Sell Fast. Stay Local.",
              assetPath: 'assets/images/referral_image.webp')
        ],
      ),
    );

  Widget _rowContainer(
      {required String title,
      required String description,
      required String assetPath}) => Row(children: [
      Container(
        // height: 74.h,
        // width: 74.w,
        padding: EdgeInsets.all(10.h),
        decoration: BoxDecoration(
          color: AppTheme.lightGrey,
          borderRadius: BorderRadius.circular(8),
        ),
        child: ConstrainedBox(
          constraints: BoxConstraints(
            maxHeight: 55.h,
            maxWidth: 55.w,
          ),
          child: Image.asset(assetPath, fit: BoxFit.contain),
        ),
      ),
      SizedBox(
        width: 12.w,
      ),
      Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            maxLines: 2,
            style: Theme.of(context).textTheme.labelLarge?.copyWith(
              color: AppTheme.textBlack,
              fontSize: 11.sp,
              fontWeight: FontWeight.w600,
              
            ),
          ),
          Text(
            description,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: AppTheme.textColor,
              fontSize: 10.sp,
              fontWeight: FontWeight.w500,
              
            ),),
        ],
      )
    ]);
}
