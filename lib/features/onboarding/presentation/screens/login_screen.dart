import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/validators/validators.dart';
import '../../../../core/widgets/round_button.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../bloc/login/login_bloc.dart';
import '../enums/login_status.dart';
import '../enums/referral_validation_status.dart';
import '../widgets/phone_number_field.dart';
import '../widgets/referral_suffix_icon.dart';
import '../widgets/rich_text_legal.dart';
import 'help_support_sheet.dart';

class LoginScreen extends StatefulWidget {
  final String? referralCode;
  const LoginScreen({super.key, this.referralCode});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> with RouteAware {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _referralCodeController = TextEditingController();
  final FocusNode _phoneFocusNode = FocusNode();

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    routeObserver.subscribe(this, ModalRoute.of(context)! as PageRoute);
  }

  @override
  void didPopNext() {
    _phoneFocusNode.requestFocus();
    super.didPopNext();
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    _phoneFocusNode.dispose();
    _phoneController.dispose();
    _referralCodeController.dispose();
    super.dispose();
  }

  @override
  void initState() {
    super.initState();
    
    // Pre-fill referral code if provided via deep link
    if (widget.referralCode != null && widget.referralCode!.isNotEmpty) {
      _referralCodeController.text = widget.referralCode!;
      // Trigger referral code validation
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (mounted) {
          context.read<LoginBloc>().add(ReferralCodeChanged(widget.referralCode!));
        }
      });
    }
    
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _phoneFocusNode.requestFocus();
      }
    });
  }

  void _showHelpSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      barrierColor: Colors.black.withValues(alpha:0.1),
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 4.0, sigmaY: 4.0),
        child: const HelpSupportSheet(),
      ),
    );
  }

  @override
  Widget build(BuildContext context) => ScreenWrapper(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: BlocConsumer<LoginBloc, LoginState>(
            listener: (context, state) {
              if (state.status == LoginStatus.failure && state.errorMessage != null) {
                ToastUtils.showErrorToast(message: state.errorMessage!);
                context.read<LoginBloc>().add(LoginStatusReset());
              } else if (state.status == LoginStatus.otpSent) {
                ToastUtils.showSuccessToast(message: "OTP Sent Successfully!");
                context.pushNamed(
                  AppRoutes.otpName,
                  pathParameters: {
                    'phoneNumber': "${state.countryDialCode}${state.localPhoneNumber}",
                  },
                  queryParameters: {
                    'referralCode': state.referralCode,
                  },
                );
                context.read<LoginBloc>().add(LoginStatusReset());

              }
            },
            builder: (context, state) => Form(
                key: _formKey,
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 22.5.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: <Widget>[
                      Expanded(
                        child: SingleChildScrollView(
                          physics: const ClampingScrollPhysics(),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              SizedBox(height: 40.6.h),
                              Text(
                                  "join",
                                  style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      fontSize: 24.sp
                                  )
                              ),
                              SizedBox(height: 16.24.h),
                              Text(
                                "What’s your mobile number ?",
                                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                                  fontWeight: FontWeight.w400,
                                  fontSize: 16.sp,
                                ),
                              ),
                              SizedBox(height: 32.48.h),
                              CustomPhoneNumberField(
                                focusNode: _phoneFocusNode,
                                phoneNumberController: _phoneController,
                                onCountryChanged: (dialCode, isoCode) {
                                  context
                                      .read<LoginBloc>()
                                      .add(CountryChanged(dialCode, isoCode));
                                },
                                onLocalPhoneNumberChanged: (localNumber) {
                                  context
                                      .read<LoginBloc>()
                                      .add(LocalPhoneNumberChanged(localNumber));
                                },
                                validator: (value) => Validators.validatePhoneNumber(value),
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 18.sp, letterSpacing: 1.5),
                              ),
                              if (state.isPhoneNumberValidMessage != '' && state.localPhoneNumber != "" && !state.isPhoneNumberValid)
                                Padding(
                                  padding: EdgeInsets.only(top: 8.h, left: 4.w),
                                  child: Text(
                                    state.isPhoneNumberValidMessage ?? "",
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                        color: Colors.red,
                                        fontSize: 12.sp
                                    ),
                                  ),
                                ),
                              SizedBox(height: 20.h),
                              TextFormField(
                                controller: _referralCodeController,
                                decoration: InputDecoration(
                                  labelText: 'Referral Code (Optional)',
                                  hintText: 'Enter Referral Code',
                                  counterText: "",
                                  suffixIcon: InkWell(
                                    onTap: () {
                                      if(state.referralCodeStatus == ReferralValidationStatus.invalid){
                                        _referralCodeController.clear();
                                        context.read<LoginBloc>().add(const ReferralCodeChanged(""));
                                      }
                                    }, child: ReferralSuffixIcon(state: state)),
                                ),
                                style: Theme.of(context).textTheme.labelSmall?.copyWith(fontSize: 18.sp, letterSpacing: 1.5,fontWeight: FontWeight.w500),
                                keyboardType: TextInputType.text,
                                textInputAction: TextInputAction.done,
                                maxLength: 6,
                                showCursor: true,
                                textCapitalization: TextCapitalization.characters,
                                inputFormatters: [
                                  FilteringTextInputFormatter.allow(RegExp(r'[a-zA-Z0-9]')),
                                ],
                                enableInteractiveSelection: true,
                                onChanged: (value) {
                                  context.read<LoginBloc>().add(ReferralCodeChanged(value));
                                },
                              ),
                              if (state.referralCodeMessage != null && state.referralCodeStatus != ReferralValidationStatus.loading)
                                Padding(
                                  padding: EdgeInsets.only(top: 8.h, left: 4.w),
                                  child: Text(
                                    state.referralCodeMessage!,
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                      color: state.referralCodeStatus == ReferralValidationStatus.valid
                                          ? Colors.green
                                          : (state.referralCodeStatus == ReferralValidationStatus.invalid || state.referralCodeStatus == ReferralValidationStatus.apiError)
                                          ? Colors.red
                                          : Colors.grey,
                                      fontSize: 12.sp,
                                    ),
                                  ),
                                ),
                              SizedBox(height: 20.h),
                              const Center(child: RichTextLegal()),
                              SizedBox(height: 20.h),
                            ],
                          ),
                        ),
                      ),
                      Column(
                        children: [
                          RoundButton(
                            text: 'Send OTP',
                            isLoading: state.status == LoginStatus.loading,
                            onPressed: state.isSubmissionAllowed && state.status != LoginStatus.loading
                                ? () {
                              if (_formKey.currentState!.validate()) {
                                FocusScope.of(context).unfocus();
                                context
                                    .read<LoginBloc>()
                                    .add(SendOtpButtonPressed());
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
                    ],
                  ),
                ),
              ),
          ),
        )
    );
}