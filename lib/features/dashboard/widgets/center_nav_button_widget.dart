import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CenterNavButtonWidget extends StatelessWidget {
  final VoidCallback onTap;
  final double size;

  const CenterNavButtonWidget({
    super.key,
    required this.onTap,
    required this.size,
  });

  @override
  Widget build(BuildContext context) {
    final iconSize = size * 0.65;

    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: EdgeInsets.only(left: 4),
        width: size,
        height: size,
        alignment: Alignment.center,
        child: Transform.scale(
          scale: 2.5, // makes icon bigger if asset has padding
          child: Image.asset(
            'assets/icon/pay.webp',
            width: iconSize,
            height: iconSize,
            filterQuality: FilterQuality.high,
          ),
        ),
      ),
    );
  }
}
