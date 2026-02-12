import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/extension/date_extensions.dart';
import '../../../core/extension/text_extension.dart';
import '../../../core/navigation/app_routers.dart';
import '../../../core/network/api_constants.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/utils/asset_utils.dart';
import '../../../core/utils/date_utils.dart';
import '../../../core/utils/helper.dart';
import '../../../core/utils/ui_utils.dart';
import '../../../core/widgets/custom_network_image.dart';
import '../domain/entities/service_provider_enitity.dart';
import '../presentation/helper/enums/request_status.dart';
import '../presentation/helper/extensions/request_status_extensions.dart';
import 'call_bottom_sheet.dart';

class ServiceProviderListScreen extends StatelessWidget {
  final SpList spList;
  final bool isFromMyRequest;
  final VoidCallback onTap;

  const ServiceProviderListScreen({
    required this.spList, required this.isFromMyRequest, required this.onTap, super.key,
  });

  @override
  Widget build(BuildContext context) {
    final status = RequestStatusExtension.fromString(
      spList.status ?? '',
    );
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.only(left: 16.w, right: 16.w, top: 20.h),
        child: Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(10.r),
            border: Border.all(width: 1.h, color: AppTheme.grey),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withAlpha(39),
                blurRadius: 20,
                offset: const Offset(0, -5),
              ),
            ],
          ),
          child: Padding(
            padding: EdgeInsets.all(10.r),
            child: Column(
              children: [
                Row(
                  children: [
                    CustomNetworkImage(
                      isCircular: true,
                      height: 60.h,
                      width: 60.w,
                      imageUrl: '${ApiConstants.s3BucketPathWithoutSlash}${spList.imageUrl}',
                    ),
                    SizedBox(width: 10.w),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Row(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  Text(
                                    spList.name.capitalizeWords(),
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: Theme.of(
                                      context,
                                    ).textTheme.labelMedium?.copyWith(
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  Visibility(
                                    visible:
                                        spList.status ==
                                        RequestStatus.active.value,
                                    child: Row(
                                      children: [
                                        SizedBox(width: 5.w),
                                        Image.asset(
                                          AppIcons.verifiedCheck,
                                          width: 10.w,
                                          height: 10.h,
                                        ),
                                      ],
                                    ),
                                  ),
                                ],
                              ),

                              Visibility(
                                visible: isFromMyRequest,
                                child: Text(
                                  LocalDateUtils.convertUtcToLocal(DateTime.parse(spList.date ?? DateTime.now().toString())).toString().toFormattedDate() ?? '',
                                  style: Theme.of(
                                    context,
                                  ).textTheme.labelMedium?.copyWith(
                                    fontWeight: FontWeight.w500,
                                    fontSize: 12.sp,
                                    color: AppTheme.color333333,
                                  ),
                                ),
                              ),

                              // isFromMyRequest
                              //     ? Text(
                              //       spList.date?.toFormattedDate() ?? '',
                              //       style: Theme.of(
                              //         context,
                              //       ).textTheme.labelMedium?.copyWith(
                              //         fontWeight: FontWeight.w500,
                              //         fontSize: 12.sp,
                              //         color: AppTheme.color333333,
                              //       ),
                              //     )
                              //     : GestureDetector(
                              //       onTap:
                              //           () => SharePlus.instance.share(
                              //             ShareParams(text: 'Fayda Fx'),
                              //           ),
                              //       child: Image.asset(
                              //         AppIcons.shareNodes,
                              //         width: 20.w,
                              //         height: 20.h,
                              //         color: AppTheme.primaryColor,
                              //       ),
                              //     ),
                            ],
                          ),
                          SizedBox(height: 3.h),
                          Container(
                            padding: EdgeInsets.symmetric(
                              horizontal: 6.w,
                              vertical: 2.h,
                            ),
                            decoration: BoxDecoration(
                              color: AppTheme.colorF2F2F2,
                              borderRadius: BorderRadius.circular(100),
                            ),
                            child: Text(
                              spList.category.name?.capitalize() ?? '',
                              style: Theme.of(
                                context,
                              ).textTheme.labelMedium?.copyWith(
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                          SizedBox(height: 4.h),
                          (isFromMyRequest == true)
                              ? Text(
                                'ID: ${spList.uniqueId}',
                                style: Theme.of(
                                  context,
                                ).textTheme.labelMedium?.copyWith(
                                  fontSize: 11.sp,
                                  fontWeight: FontWeight.w400,
                                  color: AppTheme.color4D4D4D,
                                ),
                              )
                              : Text(
                                spList.specialization.capitalize(),
                                style: Theme.of(
                                  context,
                                ).textTheme.labelMedium?.copyWith(
                                  color: Colors.black,
                                  fontSize: 10.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                                overflow: TextOverflow.ellipsis,
                                maxLines: 2,
                              ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10.h),
                Divider(height: 1.h, color: AppTheme.colorCBCED1.withAlpha(51)),
                SizedBox(height: 6.h),
                Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Image.asset(
                      AppIcons.locationDot,
                      width: 12.w,
                      height: 16.h,
                    ),
                    SizedBox(width: 6.w),
                    SizedBox(
                      width: 300.w,
                      child: Text(
                        (spList.preferableWorkAddress?.isNotEmpty == true)
                            ? spList.preferableWorkAddress!
                            .map((e) => e[0].toUpperCase() + e.substring(1)) // Capitalize each word
                            .join(', ')
                            : '--',
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.labelMedium?.copyWith(
                          color: AppTheme.textBlack,
                          fontSize: 11.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 6.h),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Expanded(
                      child: Row(
                        children: [
                          Image.asset(
                            AppIcons.briefCase,
                            width: 13.w,
                            height: 12.h,
                          ),
                          SizedBox(width: 6.w),
                          SizedBox(
                            width: 80.w,
                            child: Text(
                              '${spList.experience.toString()} Years',
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: Theme.of(
                                context,
                              ).textTheme.labelMedium?.copyWith(
                                color: AppTheme.textBlack,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          Image.asset(AppIcons.clock, width: 13.w, height: 12.h),
                          SizedBox(width: 6.w),
                          Text(
                            '${spList.openingTime} - ${spList.closingTime}',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(
                              color: AppTheme.textBlack,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w500,
                            ),
                            maxLines: 1,
                          ),
                        ],
                      ),
                    ),
                    Expanded(
                      child: Row(
                        children: [
                          Image.asset(
                            AppIcons.moneyBill,
                            width: 13.w,
                            height: 12.h,
                          ),
                          SizedBox(width: 6.w),
                          SizedBox(
                            width: 90.w,
                            child: Text(
                              'Starts from ${Helper.formatIndianCurrency(spList.budget)}',
                              style: Theme.of(
                                context,
                              ).textTheme.labelMedium?.copyWith(
                                color: AppTheme.textBlack,
                                fontSize: 11.sp,
                                fontWeight: FontWeight.w500,
                              ),
                              overflow: TextOverflow.ellipsis,
                              maxLines: 1,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 9.h),
                Divider(height: 1.h, color: AppTheme.colorCBCED1.withAlpha(51)),
                SizedBox(height: 7.h),
                isFromMyRequest
                    ? Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Container(
                          padding: EdgeInsets.symmetric(
                            horizontal: 10.5.r,
                            vertical: 4.5.r,
                          ),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(100.r),
                            color: status.bgColor,
                          ),
                          child: Text(
                            getStatusText(spList.status ?? ''),
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(
                              color: status.textColor,
                              fontSize: 11.sp,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                        Visibility(
                          visible: spList.status?.toLowerCase() == 'pending' || spList.status?.toLowerCase() == 'active',
                          child: InkWell(
                            onTap: () {
                              if (isFromMyRequest == true) {
                                if(spList.status?.toLowerCase() == 'pending'){
                                  context.push(
                                    AppRoutes.myRole,
                                    extra: {
                                      'spList': spList,
                                      'fromRequest': true,
                                    },);
                                }
                              } else {
                                showCallBottomSheet(context, spList.mobileNumber,'service');
                              }
                            },
                            child: Text(
                              getProfileText(spList.status ?? ''),
                              style: Theme.of(
                                context,
                              ).textTheme.labelMedium?.copyWith(
                                color: AppTheme.primaryColor,
                                fontSize: 12.sp,
                                fontWeight: FontWeight.w500,
                              ),
                            ),
                          ),
                        ),
                      ],
                    )
                    : Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          '${spList.testimonialData.length} Testimonial',
                          style: Theme.of(
                            context,
                          ).textTheme.labelMedium?.copyWith(
                            color: AppTheme.textBlack,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        GestureDetector(
                          onTap: () {
                            showCallBottomSheet(context, spList.mobileNumber,'service');
                          },
                          child: Text(
                            'View Contact',
                            style: Theme.of(
                              context,
                            ).textTheme.labelMedium?.copyWith(
                              color: AppTheme.primaryColor,
                              fontSize: 12.sp,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                        ),
                      ],
                    ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
