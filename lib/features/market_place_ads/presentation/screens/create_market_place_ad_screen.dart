import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/helper/confetti/confetti_helper.dart' deferred as confetti_helper;
import '../../../../core/helper/confetti/superb_confetti.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/domain/entities/service_category.dart';
import '../bloc/create_product/create_market_place_ad_bloc.dart';
import '../widgets/create_market_place_ad_form.dart';


class CreateMarketPlaceAdScreen extends StatefulWidget {
  const CreateMarketPlaceAdScreen({super.key});

  @override
  State<CreateMarketPlaceAdScreen> createState() => _CreateMarketPlaceAdScreenState();
}

class _CreateMarketPlaceAdScreenState extends State<CreateMarketPlaceAdScreen> {


  @override
  void didChangeDependencies() {
    final state = GoRouterState.of(context);
    final extra = state.extra as Map<String, dynamic>;
    final serviceCategoryList = extra['productCategoryList'] as List<ServiceCategory>;
    context.read<CreateMarketPlaceAdBloc>().add(LoadPreData(serviceCategoryList));
    super.didChangeDependencies();
  }


  @override
  Widget build(BuildContext context) {
    late OverlayEntry entry;
    return ScreenWrapper(
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10.h, left: 16.w, right: 16.w, bottom: 10.h),
            child: Row(
              children: [
                IconButton(
                  onPressed: () => context.pop(),
                  icon: const Icon(Icons.arrow_back),
                ),
                Text('Sell Product',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: 13.sp
                  ),
                ),
                const Spacer(),
              ],
            ),
          ),
          BlocConsumer<CreateMarketPlaceAdBloc, CreateMarketPlaceAdState>(
            listener: (context, state) async {
              await confetti_helper.loadLibrary();
              if (state.status == FormStatus.success) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  entry =  confetti_helper.ConfettiBaseScreen.showRewardDialog(
                      context: context, screen: SuperbConfetti(
                    jobId: state.marketPlaceId,
                    onClose: () {
                      context.pushReplacement(AppRoutes.marketPlaceAdsMyRequest);
                      entry.remove();
                    },));
                });
              } else if (state.status == FormStatus.failure) {
                ToastUtils.showErrorToast(message: "A request with the same service category already exists and is not declined.");
                context.read<CreateMarketPlaceAdBloc>().add( ResetForm());
              } else if (state.status == FormStatus.invalid) {
                ToastUtils.showToast(message: "Please fill all required fields.");
              }
            },
            builder: (context, state) => const Expanded(child: CreateMarketPlaceAdForm()),
          ),
        ],
      ),
    );
  }
}