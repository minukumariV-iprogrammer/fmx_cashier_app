import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class IconTextItem extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;

  const IconTextItem({
    super.key,
    required this.text,
    this.textStyle,
  });

  @override
  Widget build(BuildContext context) => Row(
      children: [
        Image.asset('assets/images/gift_icon.webp', height: 12.h, width: 14.w, errorBuilder: (c, o, s) => Icon(Icons.card_giftcard, size: 14.sp)),
        const SizedBox(width: 8.0),
        Text(text, style: textStyle),
      ],
    );
}