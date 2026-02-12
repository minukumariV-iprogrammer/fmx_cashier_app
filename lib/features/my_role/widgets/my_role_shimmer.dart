import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/widgets/app_shimmer.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/widgets/dotted_upload_container.dart';

class MyRoleShimmer extends StatelessWidget {
  const MyRoleShimmer({super.key});

  @override
  Widget build(BuildContext context) => Column(
      children: [
        Expanded(child: SingleChildScrollView(
          physics: const ClampingScrollPhysics(),
          child: Column(
            children: [
              SizedBox(height:40.h),
              AppShimmerView(
                shape: Shape.circle,
                child: SizedBox(
                  height: 90.h,
                  width: 90.h,
                ),
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 23.5.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 40.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    const AppShimmerView(child: Text('Contact Details')),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    const AppShimmerView(child: Text('Contact Details')),
                    SizedBox(height: 20.h,),
                    _availableWeekDayWidgetShimmer(),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    AppShimmerView(
                      child: Container(
                        height: 56.h,
                        width: double.infinity,
                        decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r)
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h,),
                    Row(
                      children: [
                        const AppShimmerView(
                          child: Text(
                            'Work or working photos',
                          ),
                        ),
                        SizedBox(width: 3.w),
                        const AppShimmerView(
                          child: Text(
                            '(max 6)',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    AppShimmerView(child: DottedImageUploadContainer(onTap: () {})),
                    SizedBox(height: 20.h),
                    Row(
                      children: [
                        const AppShimmerView(
                          child: Text(
                            'Add Testimonial',
                          ),
                        ),
                        SizedBox(width: 3.w),
                        const AppShimmerView(
                          child: Text(
                            '(max 10)',
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: 6.h),
                    AppShimmerView(child: DottedImageUploadContainer(onTap: () {})),
                    SizedBox(height: 20.h),
                    AppShimmerView(
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          style: Theme.of(
                            context,
                          ).outlinedButtonTheme.style?.copyWith(
                            side: WidgetStateProperty.resolveWith<
                                BorderSide
                            >((Set<WidgetState> states) {
                              if (states.contains(WidgetState.disabled)) {
                                return const BorderSide(color: Colors.grey);
                              }
                              return const BorderSide(
                                color: AppTheme.primaryColor,
                              );
                            }),
                          ),
                          onPressed:(){},
                          child: const Text('Send for Approval'),
                        ),
                      ),
                    ),
                    SizedBox(height: 20.h),
                  ],
                ),
              ),
            ],
          ),
        )),
      ],
    );
  Widget _availableWeekDayWidgetShimmer() => Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(children: [
          weekShimmer(),
          weekShimmer(),
          weekShimmer(),
          weekShimmer(),
        ],),
        Row(children: [
          weekShimmer(),
          weekShimmer(),
          weekShimmer(),
        ],),
        SizedBox(height: 14.h),
      ],
    );
  Widget weekShimmer()=> Padding(
      padding: EdgeInsets.symmetric(horizontal: 10.r,vertical: 10.h),
      child: Row(
        children: [
          AppShimmerView(
            child: SizedBox(
              height: 17.h,
              width: 17.w,
            ),
          ),
          SizedBox(width: 10.w,),
          const AppShimmerView(child: Text('Sun'))
        ],
      ),
    );
}