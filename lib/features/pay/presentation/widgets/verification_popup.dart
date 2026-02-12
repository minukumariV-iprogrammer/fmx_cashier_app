
import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/round_button.dart';
import '../bloc/pay_bloc.dart';


class VerificationPopup extends StatelessWidget {
  final String type;
  final bool walletExist;
  const VerificationPopup({required this.type, super.key, required this.walletExist});

  @override
  Widget build(BuildContext context) =>
      BlocProvider(
        create: (context) => sl<PayBloc>(),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 5, sigmaY: 5),
          child: Dialog(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(20.0),
            ),
            elevation: 0,
            backgroundColor: Colors.transparent,
            child: contentBox(context),
          ),
        ),
      );

  Widget contentBox(BuildContext context) => Container(
      padding: const EdgeInsets.all(24.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20.0),
        boxShadow: const [
          BoxShadow(
            color: Colors.black26,
            blurRadius: 10.0,
            offset: Offset(0.0, 10.0),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: <Widget>[
          Image.asset(
            'assets/images/verification_pending.webp',
            height: 120,
          ),
          const SizedBox(height: 24),
          Text(
            type == 'verification' ? 'Verification is' : "KYC information is",
            style: Theme
                .of(context)
                .textTheme
                .labelMedium
                ?.copyWith(
              color: AppTheme.textBlack,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          Text(
            type == 'verification' ? 'Pending' : "captured",
            style: Theme
                .of(context)
                .textTheme
                .labelMedium
                ?.copyWith(
              color: AppTheme.textBlack,
              fontSize: 20.sp,
              fontWeight: FontWeight.w700,
            ),
            textAlign: TextAlign.center,
          ),
          const SizedBox(height: 8),
          Visibility(
            visible: type == 'verification',
            child: Text(
              'Your KYC is not verified',
              style: Theme
                  .of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(
                color: AppTheme.textBlack,
                fontSize: 12.sp,
                fontWeight: FontWeight.w400,
              ),
              textAlign: TextAlign.center,
            ),
          ),
          const SizedBox(height: 16),
          BlocConsumer<PayBloc, PayState>(
            listener: (context, state) async {
              if (state.createWalletError != null) {
                ToastUtils.showErrorToast(message: state.createWalletError ?? "Something went wrong");
              } else if (state.otpSuccess != null) {
                 context.pop();
                 final readData = sl<ReadSecureDataUseCase>();
                 final mobile = await readData(key: SharedPreferenceKeys.userPhone);
                 if(context.mounted){
                   context.pushNamed(AppRoutes.otpName,
                     pathParameters: {
                       'phoneNumber': "$mobile",
                     },
                     queryParameters: {
                       'type': 'kyc',
                       'otpRequestId' : state.otpRequestId,
                     },
                   );
                 }
              }
            },
            builder: (context, state) => RoundButton(
              text: type == 'verification' ? "Let's Start" : "Send OTP",
              isLoading: state.isWalletCreatingLoading ?? false,
              onPressed:state.isWalletCreatingLoading ?? false ? null : () {
                if (type == 'verification') {
                  context.pop();
                    context.push(AppRoutes.personalDetails, extra: {'type': 'verification'});
                } else {
                  if (context.mounted) {
                    if(walletExist){
                      context.read<PayBloc>().add(const SentOtp("ACTIVATE"));
                    }else{
                      context.read<PayBloc>().add(const CreateWallet());
                    }
                  }
                }
              },
            ),
          ),
          const SizedBox(height: 16),
          Visibility(
            visible: type == 'verification',
            child: Text(
              'Redirecting to Profile Page',
              style: Theme
                  .of(context)
                  .textTheme
                  .labelMedium
                  ?.copyWith(
                color: AppTheme.primaryDarkColor,
                fontSize: 10.sp,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
}
