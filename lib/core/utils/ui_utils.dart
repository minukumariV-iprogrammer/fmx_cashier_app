import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class UiUtils {
  static EdgeInsets getPadding(BuildContext context){
    final bottomValue = MediaQuery.viewPaddingOf(context).bottom;
    if(bottomValue == 0){
      return EdgeInsets.only(left: 20.0.w, right: 20.0.w, top: 16.0.h, bottom: 25.0.h);
    }else if(bottomValue < 60){
      return EdgeInsets.only(left: 20.0.w, right: 20.0.w, top: 16.0.h, bottom: ((Platform.isIOS ? 0 : 16) + bottomValue).h);
    }else{
      return EdgeInsets.only(left: 20.0.w, right: 20.0.w, top: 1.0.h, bottom: 11.0.h);
    }
  }
}
extension StringExtensions on String {
  String capitalize() => isNotEmpty ? "${this[0].toUpperCase()}${substring(1)}" : "";

  String removeWhitespace() => replaceAll(' ', '');
}