import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../dashboard/cubit/bottom_nav_cubit.dart';
import '../bloc/deal/deals_bloc.dart';
import '../bloc/deal/deals_state.dart';

class SearchHeader extends StatelessWidget {
  String title;
  bool isFilter;
  SearchHeader({required this.title, required this.isFilter, super.key});

  @override
  Widget build(BuildContext context) => Container(
      width: double.infinity,
      padding: EdgeInsets.only(
        top: 18.h,
        left: 18.w,
        right: 14.w,
        bottom: 34.h,
      ),
      decoration: const BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/images/deal_header.webp'),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.only(
          bottomLeft: Radius.circular(40),
          bottomRight: Radius.circular(40),
        ),
      ),
      child: Column(
        children: [
          Row(
            children: [
              InkWell(
                onTap: () {
                  context.read<BottomNavCubit>().changePage(0);
                },
                child: const Icon(Icons.arrow_back, color: Colors.white),
              ),
              const Spacer(),
              Text(
                title.capitalize(),
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: AppTheme.white,
                  fontSize: 12.sp,
                  fontWeight: FontWeight.w500,
                ),
              ),
              const Spacer(),
              InkWell(
                  onTap: () {
                    context.push(AppRoutes.searchHomePage);
                  },
                  child: Image.asset('assets/images/search.webp', height: 16.h, width: 16.h)),
              SizedBox(width: 16.w),
            ],
          ),
          SizedBox(height: 16.h),
          Container(
            height: 40.h,
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: AppTheme.white,
              borderRadius: BorderRadius.circular(30),
            ),
            padding: EdgeInsets.only(left: 16.w, right: 16.w),
            child: Row(
              children: [
                Expanded(
                  child: InkWell(
                    onTap: () {
                        context.push(AppRoutes.searchFaydaStore);
                    },
                    child: TextField(
                      enabled: false,
                      decoration: InputDecoration(
                        fillColor: Colors.transparent,
                        // hintText: title == "Deals" ? " Search for deals, products and stores" : "Search for deals and products",
                        hintText: "Search for stores and products",
                        hintStyle: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(
                          color: AppTheme.greyText,
                          fontWeight: FontWeight.w400,
                          fontSize: 12.sp,
                        ),
                        border: InputBorder.none,
                        enabledBorder: InputBorder.none,
                        focusedBorder: InputBorder.none,
                        disabledBorder: InputBorder.none,
                        isCollapsed: true,
                        contentPadding: EdgeInsets.only(top: 5.h, bottom: 5.h),
                      ),
                      style: Theme.of(context).textTheme.labelSmall?.copyWith(
                        color: AppTheme.black,
                        fontWeight: FontWeight.w400,
                        fontSize: 12.sp,
                      ),
                    ),
                  ),
                ),
                // Image.asset(
                //   'assets/images/mic.webp',
                //   height: 16.h,
                //   width: 16.w,
                // ),
                Visibility(
                  visible: isFilter == true,
                  child: Container(
                    margin: EdgeInsets.symmetric(horizontal: 16.w),
                    height: double.infinity,
                    width: 1.w,
                    color: AppTheme.colorB2B2B2,
                  ),
                ),
                Visibility(
                  visible: isFilter == true,
                  child: Image.asset(
                    'assets/images/filter.webp',
                    height: 16.h,
                    width: 16.w,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
}
