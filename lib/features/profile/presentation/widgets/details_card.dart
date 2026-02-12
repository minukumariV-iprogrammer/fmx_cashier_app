import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../domain/entities/user_profile.dart';

class DetailsCard extends StatelessWidget {
  final UserProfile userProfile;
  const DetailsCard({required this.userProfile, super.key});
  @override
  Widget build(BuildContext context) => Container(
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withValues(alpha:0.2),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Column(
        children: [
          _InfoRow(label: 'Title', value: userProfile.title.isEmpty ? null : userProfile.title),
          _InfoRow(label: 'First Name', value: userProfile.firstName.isEmpty ? null : userProfile.firstName),
          _InfoRow(label: 'Last Name', value: userProfile.lastName.isEmpty ? null : userProfile.lastName),
          _InfoRow(label: 'Date of Birth', value: userProfile.dateOfBirth != null ? DateFormat('dd MMM, yyyy').format(userProfile.dateOfBirth ?? DateTime.now()) : null),
          _InfoRow(label: 'Date of Anniversary', value: userProfile.dateOfAnniversary != null ? DateFormat('dd MMM, yyyy').format(userProfile.dateOfAnniversary!) : null),
          _InfoRow(label: 'Email', value: userProfile.email),
          _InfoRow(label: 'Mobile', value: userProfile.mobile),
          _InfoRow(label: 'Gender', value: userProfile.gender.isEmpty ? null : userProfile.gender),
          _InfoRow(label: 'Occupation', value: userProfile.occupation),
          _InfoRow(label: 'Address Line 1', value: userProfile.addressLineOne, hasDivider: false),
          _InfoRow(label: 'Address Line 2', value: userProfile.addressLineTwo, hasDivider: false),
          _InfoRow(label: 'City', value: userProfile.cityName.capitalize()),
          _InfoRow(label: 'State', value: userProfile.state),
          _InfoRow(label: 'Pincode', value: userProfile.zipCode),
          _InfoRow(label: 'PAN', value: userProfile.panCard),
        ],
      ),
    );
}

class _InfoRow extends StatelessWidget {
  final String label;
  final String? value;
  final bool hasDivider;
  const _InfoRow({
    required this.label,
    this.value,
    this.hasDivider = true,
  });

  @override
  Widget build(BuildContext context) => Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      label.capitalize(),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.greyText,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    SizedBox(height: 4.h),
                    Text(
                      value ?? '+ ADD',
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.textBlack,
                        fontSize: 12.sp,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        if (hasDivider)
          Padding(
            padding: EdgeInsets.only(left: 16.w),
            child: Divider(
              height: 1,
              color: Colors.grey.shade200,
            ),
          ),
      ],
    );
}