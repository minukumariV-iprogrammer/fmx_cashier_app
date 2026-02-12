import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../theme/app_theme.dart';

enum Shape {
  rectangular,
  circle,
}

class AppShimmerView extends StatelessWidget {
  final Widget child;
  final bool isLoading;
  final Shape? shape;

  const AppShimmerView({required this.child, super.key, this.isLoading=true, this.shape=Shape.rectangular});

  @override
  Widget build(BuildContext context) => (isLoading) ? Shimmer.fromColors(
        baseColor: AppTheme.shimmerColor,
        highlightColor: Colors.white,
        child: Container(
          decoration: BoxDecoration(
              color: Colors.grey,
              borderRadius: BorderRadius.circular(shape==Shape.rectangular?5.r:50.r)
          ),
          child: child,
        )) :child;
}
