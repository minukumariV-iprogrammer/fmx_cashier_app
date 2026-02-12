import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import './terms_and_privacy_sheet_content.dart';


class RichTextLegal extends StatelessWidget {
  const RichTextLegal({super.key});


  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return RichText(
      textAlign: TextAlign.left,
      text: TextSpan(
        style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.sp,fontWeight: FontWeight.w400),
        children: <TextSpan>[
          const TextSpan(text: 'By continuing you accept our '),
          TextSpan(
            text: 'Terms & Conditions and Privacy Policy',
            style: theme.textTheme.bodyMedium?.copyWith(fontSize: 12.sp,fontWeight: FontWeight.w400,color: theme.primaryColorLight,),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                showTermsAndPrivacyBottomSheet(context);
              },
          ),
        ],
      ),
    );
  }
}