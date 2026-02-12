
import 'coupon_entity.dart';
import 'coupon_history_summary_entity.dart';

class SharedEntity{
  final List<CouponEntity> coupons;
  final CouponHistorySummaryEntity summary;

  SharedEntity({
    required this.coupons,
    required this.summary,
  });
}