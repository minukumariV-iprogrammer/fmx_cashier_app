import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
// import 'package:pinput/pinput.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/round_button.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../bloc/otp/otp_bloc.dart';
import 'help_support_sheet.dart';


class OtpVerificationScreen extends StatefulWidget {
  final String fromWhere;
  final String? otpRequestId;
  final String? merchantDetailId;
  final String? amount;


  const OtpVerificationScreen({required this.fromWhere, super.key, this.otpRequestId, this.merchantDetailId, this.amount});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _pinController = TextEditingController();
  final FocusNode _pinFocusNode = FocusNode();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _pinFocusNode.requestFocus();
    });
  }

  String? _getPinputError(OtpState state) {
    if (state.status == OtpStatus.failure && state.errorMessage != null) {
      if (state.errorMessage!.toLowerCase().contains('otp')) {
        return state.errorMessage;
      }
    }
    return null;
  }

  @override
  void dispose() {
    _pinController.dispose();
    _pinFocusNode.dispose();
    super.dispose();
  }

  void _showHelpSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (BuildContext context) => const HelpSupportSheet(),
    );
  }

  @override
  Widget build(BuildContext context) {
    // final defaultPinTheme = PinTheme(
    //   width: 55.w,
    //   height: 55.w,
    //   textStyle: Theme.of(context).textTheme.labelSmall?.copyWith(
    //       fontSize: 22.sp,
    //       color: Theme.of(context).textTheme.bodyLarge?.color ?? Colors.black,
    //       fontWeight: FontWeight.w600),
    //   decoration: BoxDecoration(
    //     color: AppTheme.backgroundColor,
    //     border: Border.all(color: AppTheme.grey),
    //     borderRadius: BorderRadius.circular(8.r),
    //   ),
    // );

    // final focusedPinTheme = defaultPinTheme.copyDecorationWith(
    //   border: Border.all(color: AppTheme.primaryColor, width: 2),
    // );
    //
    // final errorPinTheme = defaultPinTheme.copyDecorationWith(
    //   border: Border.all(color: Colors.redAccent, width: 2),
    // );

    return BlocConsumer<OtpBloc, OtpState>(
      listener: (context, state) async {
        if (state.status == OtpStatus.failure && state.errorMessage != null) {
          if (state.errorMessage!.toLowerCase().contains('invalid')) {
           
          }else{
            if(widget.fromWhere == "transaction"){
              context.pop("failure");
            }else{
              context.pop();
            }
          }
          _pinController.clear();
        } else if (state.status == OtpStatus.success) {
          if(widget.fromWhere == 'login'){
            ToastUtils.showSuccessToast(message: "Login Successful!");
            final isNewUser = state.isNewUser ?? false;
            if (context.mounted) {
              if (isNewUser) {
                // New user - show onboarding screen
                context.go(AppRoutes.onboardingScreen);
              } else {
                // Old user - go directly to dashboard
                context.go(AppRoutes.appDashboard);
              }
            }
          }else if(widget.fromWhere == "kyc"){
            ToastUtils.showSuccessToast(message: "KYC verification successful");
            final saveData =  sl<SaveSecureDataUseCase>();
            await saveData(key: SharedPreferenceKeys.kycStatus, value: "1");
            if(context.mounted){
              context.pushReplacement(AppRoutes.pay);
            }
          }else if(widget.fromWhere == "transaction") {
            ToastUtils.showSuccessToast(message: "Transaction Successful");
            context.pop("success");
          }
        } else if (state.status == OtpStatus.resent) {
          ToastUtils.showSuccessToast(message: "New OTP sent!");
          _pinController.clear();
          _pinFocusNode.requestFocus();
        }
      },
      builder: (context, state) => ScreenWrapper(
          child: Form(
            key: _formKey,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 22.5.w),
              child: Column(
                children: [
                  Expanded(
                    child: SingleChildScrollView(
                      physics: const ClampingScrollPhysics(),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          SizedBox(height: 32.48.h),
                          Visibility(
                            visible: widget.fromWhere != 'login',
                            child: Column(
                              children: [
                                IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back, color: AppTheme.primaryColor,)),
                              ],
                            ),
                          ),
                          SizedBox(height: 16.h),
                          Text(
                            'Enter the OTP we texted you',
                            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                              fontWeight: FontWeight.w700,
                              fontSize: 24.sp
                            ),
                          ),
                          SizedBox(height: 12.18.h),

                          Row(
                            children: [
                              Text(
                                "We've sent an SMS to +91${state.phoneNumber.replaceAll("+91", " ")}",
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontSize: 16.sp,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              SizedBox(width: 10.w,),
                              Visibility(
                                visible: widget.fromWhere == 'login',
                                child: InkWell(
                                  onTap: () {
                                    if (context.canPop()) {
                                      context.pop();
                                    }
                                  },
                                  child: Image.asset(
                                    'assets/images/edit.webp',
                                    color: AppTheme.primaryColor,
                                    height: 16.h,
                                    width: 16.w,
                                  ),),
                              ),
                            ],

                          ),
                          SizedBox(height: 16.24.h),
                          // Center(
                          //   child: Pinput(
                          //     controller: _pinController,
                          //     focusNode: _pinFocusNode,
                          //     length: 6,
                          //     inputFormatters: [
                          //       FilteringTextInputFormatter.digitsOnly,
                          //     ],
                          //     mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          //     defaultPinTheme: defaultPinTheme,
                          //     focusedPinTheme: focusedPinTheme,
                          //     errorPinTheme: errorPinTheme,
                          //     forceErrorState: state.status == OtpStatus.failure,
                          //     errorText: _getPinputError(state),
                          //     errorTextStyle: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.redAccent, fontSize: 12.sp),
                          //     pinAnimationType: PinAnimationType.fade,
                          //     validator: (pin) {
                          //       if (pin == null || pin.isEmpty) {
                          //         return 'Please enter the OTP';
                          //       }
                          //       if (pin.length < 6) {
                          //         return 'Please enter the 6-digit OTP.';
                          //       }
                          //       return null;
                          //     },
                          //     onCompleted: (pin) {
                          //       context.read<OtpBloc>().add(OtpChanged(pin,widget.fromWhere,otpRequestId: widget.otpRequestId));
                          //       if (_formKey.currentState!.validate()) {
                          //         context.read<OtpBloc>().add(OtpSubmitted(widget.fromWhere,otpRequestId: widget.otpRequestId,merchantDetailId: widget.merchantDetailId,amount: widget.amount));
                          //       }
                          //     },
                          //
                          //     onChanged: (pin) {
                          //       if (state.status == OtpStatus.failure) {
                          //         context.read<OtpBloc>().add(OtpChanged(pin,widget.fromWhere,otpRequestId: widget.otpRequestId));
                          //       }
                          //     },
                          //   ),
                          // ),
                          SizedBox(height: 16.24.h),
                          Text(
                            'Your 6 digit code is on its way. This can sometimes take a few moments to arrive.',
                            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                              fontSize: 13.sp,
                              color: AppTheme.greyText
                            ),
                          ),
                          SizedBox(height: 16.24.h),
                          Visibility(
                              visible: widget.fromWhere != 'kyc' && widget.fromWhere != 'transaction',
                              child: buildResendButton(context, state)),
                          SizedBox(height: 20.h),
                        ],
                      ),
                    ),
                  ),

                  // Bottom Content (Buttons)
                  Column(
                    children: [
                      Visibility(
                        visible: widget.fromWhere == 'kyc',
                        child: RoundButton(
                          text: 'Complete KYC Verification',
                          isLoading: state.status == OtpStatus.loading,
                          onPressed: state.isOtpComplete && state.status != OtpStatus.loading
                              ? () {
                            if (_formKey.currentState!.validate()) {
                              context.read<OtpBloc>().add(OtpSubmitted(widget.fromWhere,otpRequestId: widget.otpRequestId));
                            }
                          }
                              : null,
                        ),
                      ),
                      Visibility(
                        visible: widget.fromWhere == 'transaction',
                        child: RoundButton(
                          text: 'Pay',
                          isLoading: state.status == OtpStatus.loading,
                          onPressed: state.isOtpComplete && state.status != OtpStatus.loading
                              ? () {
                            if (_formKey.currentState!.validate()) {
                              context.read<OtpBloc>().add(OtpSubmitted(widget.fromWhere,otpRequestId: widget.otpRequestId,merchantDetailId: widget.merchantDetailId,amount: widget.amount));
                            }
                          }
                              : null,
                        ),
                      ),
                      Visibility(
                        visible: widget.fromWhere == 'login',
                        child: Column(
                          children: [
                            RoundButton(
                              text: 'Login',
                              isLoading: state.status == OtpStatus.loading,
                              onPressed: state.isOtpComplete && state.status != OtpStatus.loading
                                  ? () {
                                if (_formKey.currentState!.validate()) {
                                  context.read<OtpBloc>().add(OtpSubmitted(widget.fromWhere,otpRequestId: widget.otpRequestId));
                                }
                              }
                                  : null,
                            ),
                            Padding(
                              padding: EdgeInsets.only(bottom: MediaQuery.viewPaddingOf(context).bottom),
                              child: Center(
                                child: TextButton(
                                  onPressed: () =>  _showHelpSheet(context),
                                  child: RichText(
                                    text: TextSpan(
                                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                      ),
                                      children: <TextSpan>[
                                        TextSpan(text: 'Not able to Login? ',
                                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                              color: AppTheme.textBlack,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13.sp
                                          ),
                                        ),
                                        TextSpan(
                                          text: 'Get help',
                                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                              color: Theme.of(context).primaryColor,
                                              fontWeight: FontWeight.bold,
                                              fontSize: 13.sp
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ],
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

  Widget buildResendButton(BuildContext context, OtpState state) {
    String buttonText;
    final buttonEnabled = state.isResendAllowed && state.status != OtpStatus.resendLoading;

    if (state.isInLongCooldown) {
      buttonText = 'Try again in ${Helper.formatOtpTimerDuration(state.timerDurationRemaining)}';
    } else if (state.isResendAllowed) {
      buttonText = 'Resend OTP';
    } else {
      buttonText = 'Resend OTP in ${Helper.formatOtpTimerDuration(state.timerDurationRemaining)}';
    }

    return TextButton(
      style: ButtonStyle(
        padding: WidgetStateProperty.all(EdgeInsets.zero),
      ),
      onPressed: buttonEnabled
          ? () {
        context.read<OtpBloc>().add(ResendOtpRequested(widget.fromWhere,otpRequestId: widget.otpRequestId));
      }
          : null,
      child: Text(
        buttonText,
        style: Theme
            .of(context)
            .textTheme
            .bodyMedium
            ?.copyWith(
          fontSize: 16.sp,
          fontWeight: FontWeight.w500,
          color: buttonEnabled
              ? AppTheme.primaryColor
              : AppTheme.greyText,
        ),
      ),
    );
  }
}