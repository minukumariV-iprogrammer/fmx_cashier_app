import 'package:intl/intl.dart' show DateFormat;

import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../../../core/utils/date_utils.dart';
import '../../../home/data/models/announcement_request_model.dart';
import '../../domain/entities/coupon_entity.dart';
import '../../domain/entities/coupon_history_summary_entity.dart';
import '../../domain/entities/shared_entity.dart';
import '../../presentation/screens/coupons_screen.dart';
import '../model/get_coupons_request_model.dart';

abstract class CouponsDataSource {
  Future<SharedEntity> getCouponsList(String selectedFilter,num pageNumber);
  Future<String> getAnnouncement();
}

class CouponsDataSourceImpl implements CouponsDataSource {
  final ApiService _apiService;
  CouponsDataSourceImpl(this._apiService);
  @override
  Future<SharedEntity> getCouponsList(String selectedFilter,num pageNumber) async {
    final requestModel = GetCouponsRequestModel(
      page: pageNumber,
      limit: 10,
      filter: selectedFilter == CouponConst.fromShopping ? "eligible" : selectedFilter == CouponConst.wonPrice ? "won": "eligible",
    );
    final responseModel = await handleApiCall(_apiService.getCouponsList(requestModel));
    if(responseModel.success == true) {
      final couponEntityList = <CouponEntity>[];
      final DateTime today =
      DateTime.now().toLocal(); // current local date & time
      final DateTime todayDateOnly =
      DateTime(today.year, today.month, today.day);

      for (var coupon in responseModel.data!.coupons!) {
        coupon.expiredOn =  "2026-01-21T17:36:53.603Z";
        String expiredOnValue = '--';

        if (coupon.expiredOn != null && coupon.expiredOn!.isNotEmpty) {
          try {
            final DateTime expiredDate =
            DateTime.parse(coupon.expiredOn!).toLocal();

            // Date-only comparison
            final DateTime expiredDateOnly =
            DateTime(expiredDate.year, expiredDate.month, expiredDate.day);

            if (expiredDateOnly.isBefore(todayDateOnly)) {
              expiredOnValue = 'Expired';
            } else {
              expiredOnValue =
                  DateFormat('d MMM yyyy').format(expiredDate);
            }
          } catch (e) {
            expiredOnValue = '--';
          }
        }

        couponEntityList.add(
          CouponEntity(
            isClaimed: coupon.isRedeemed ?? false,
            transactionId: coupon.transactionId ?? "--",
            transactionDateTime: LocalDateUtils.convertUtcToLocal(DateTime.parse(coupon.issuedDate!)),
            couponId: coupon.couponCode ?? "",
            storeName: coupon.storeName ?? "",
            storeId: coupon.storeId ?? "",
            storeAddress: coupon.storeAddress ?? '',
            storeDisplayId: coupon.storeDisplayId ?? '--',
              expiredOn:expiredOnValue
          ),
        );
      }
      final sharedEntity = SharedEntity(
        coupons: couponEntityList,
        summary: CouponHistorySummaryEntity(
          totalCoupons: responseModel.data?.summary?.totalCoupons ?? 0,
          wonCoupons: responseModel.data?.summary?.wonCoupons ?? 0,
          unclaimedCoupons: responseModel.data?.summary?.unclaimedCoupons ?? 0,
          drawInfoText: "",
        ),
      );
      return sharedEntity;
    }else{
     return SharedEntity(coupons: [], summary: const CouponHistorySummaryEntity(
       totalCoupons: 0,
       wonCoupons: 0,
       unclaimedCoupons: 0,
       drawInfoText: "",
     ));
    }
  }

  @override
  Future<String> getAnnouncement() async {
    final request = AnnouncementRequestModel(
        page: 1,
        limit: 10,
        isPromotionNull: true
    );

    final responseModelAnus = await handleApiCall(_apiService.appAnnouncements(request));
    if(responseModelAnus.success == true){
      if(responseModelAnus.data?.result != null && responseModelAnus.data?.result != []){
        return responseModelAnus.data?.result?[0].description ?? "";
      }else{
        return "No Announcement available";
      }
    }else{
      throw ServerException(message: '');
    }
  }
}