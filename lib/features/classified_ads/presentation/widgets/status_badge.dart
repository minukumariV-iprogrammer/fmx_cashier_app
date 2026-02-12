import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/utils/ui_utils.dart';

class StatusBadge extends StatelessWidget {
  final String status;

  const StatusBadge({required this.status, super.key});

  ({Color backgroundColor, Color textColor}) _getStatusColors(String status) {
    switch (status.toLowerCase()) {
      case 'active':
      case 'live':
        return (
        backgroundColor: const Color(0xFFE4F8E9),
        textColor: const Color(0xFF2E7D32)
        );
      case 'pending':
      case 'in draft':
        return (
        backgroundColor: const Color(0xFFFFF4E0),
        textColor: const Color(0xFFF9A825)
        );
      case 'declined':
      case 'expired':
        return (
        backgroundColor: const Color(0xFFFDEDED),
        textColor: const Color(0xFFC62828)
        );
      default: // Fallback for any other status
        return (
        backgroundColor: const Color(0xFFF5F5F5),
        textColor: const Color(0xFF616161)
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final statusColors = _getStatusColors(status);

    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      decoration: BoxDecoration(
        color: statusColors.backgroundColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Text(
        status.capitalize(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          fontWeight: FontWeight.w500,
          fontSize: 12.sp,
          // 3. Apply the text color
          color: statusColors.textColor,
        ),
      ),
    );
  }
}

// How to use it:
// StatusBadge(status: jobAd.status)