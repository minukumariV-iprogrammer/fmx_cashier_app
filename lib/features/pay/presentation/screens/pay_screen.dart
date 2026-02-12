import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:mobile_scanner/mobile_scanner.dart';

import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/network/encryption/encryption_service.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/helper.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../../core/widgets/round_button.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../classified_ads/presentation/widgets/controlled_text_field.dart';
import '../../../home/presentation/cubit/wallet/get_wallet_cubit.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../../reward_calculator/domain/entities/store.dart';
import '../../../reward_calculator/presentation/bloc/reward_calculator_bloc.dart';
import '../../../reward_calculator/presentation/widgets/searchable_single_select_input.dart';
import '../bloc/pay_bloc.dart';
import '../widgets/failed_popup.dart';
import '../widgets/info_widget.dart';
import '../widgets/success_popup.dart';

class PayScreen extends StatelessWidget {
  const PayScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
      providers: [
        BlocProvider(
          create: (context) => sl<PayBloc>()..add(const ServerStatus()),
        ),
        BlocProvider(
          create: (context) => sl<RewardCalculatorBloc>(),
        ),
        BlocProvider<GetWalletCubit>(
          create: (_) => sl<GetWalletCubit>()..getWallet(),
        ),
      ],
      child: const PayPage(),
    );
}

class PayPage extends StatefulWidget {
  const PayPage({super.key});

  @override
  State<PayPage> createState() => _PayPageState();
}

class _PayPageState extends State<PayPage> {
  bool serverStatus = true;
  @override
  Widget build(BuildContext context) => ScreenWrapper(
      child: GestureDetector(
        onTap: () {
          FocusScope.of(context).unfocus();
        },
        behavior: HitTestBehavior.opaque,
        child: SingleChildScrollView(
          child: Column(
            children: [
            Container(
              width: double.infinity,
              padding: EdgeInsets.only(
                top: 18.h,
                left: 18.w,
                right: 14.w,
                bottom: 18.h,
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
                          context.pop();
                        },
                        child: const Icon(Icons.arrow_back, color: Colors.white),
                      ),
                      SizedBox(width: 10.w),
                      Text(
                        "Pay to Store",
                        style: Theme
                            .of(context)
                            .textTheme
                            .labelMedium
                            ?.copyWith(
                          color: AppTheme.white,
                          fontSize: 12.sp,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const Spacer(),
                    ],
                  ),
                  SizedBox(height: 10.h),
                  Container(
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [AppTheme.color718AFF, AppTheme.primaryColor],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(20.r),
                    ),
                    child: Padding(
                      padding: EdgeInsets.only(left: 12.w, right: 12.w, top: 10.h, bottom: 10.h),
                      child: Column(
                        children: [
                          Row(
                            children: [
                              Image.asset(
                                'assets/images/coins_together.webp',
                                height: 70.h,
                                width: 70.w,
                              ),
                              SizedBox(width: 10.w),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  BlocBuilder<GetWalletCubit, GetWalletState>(
                                    builder: (context, state) {
                                      if (state is GetWalletLoadingState) {
                                        return SizedBox(
                                          width: 20.h,
                                          height: 20.h,
                                          child: const CircularProgressIndicator(
                                            strokeWidth: 1,
                                            color: AppTheme.white,
                                          ),
                                        );
                                      } else
                                      if (state is GetWalletSuccessState) {
                                        return Text(
                                            Helper.formatToText(state.walletEntity.faydaCoins),
                                          style: Theme
                                              .of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                            color: AppTheme.white,
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        );
                                      } else {
                                        return Text(
                                          '0',
                                          style: Theme
                                              .of(context)
                                              .textTheme
                                              .labelMedium
                                              ?.copyWith(
                                            color: AppTheme.white,
                                            fontSize: 20.sp,
                                            fontWeight: FontWeight.w600,
                                          ),
                                        );
                                      }
                                    },
                                  ),
                                  Text(
                                    'Available Fayda Coin Balance ',
                                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                                      color: AppTheme.white,
                                      fontSize: 14.sp,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  SizedBox(height: 6.h),
                                ],
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 10.h),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
              Text(
                'Powered by ',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.greyText,
                  fontSize: 9.sp,
                ),
              ),
              Text(
                'EnKash',
                style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.primaryColor, // or EnKash brand color
                  fontSize: 11.sp,
                  fontWeight: FontWeight.w600,
                ),
              ),
                SizedBox(width: 20.w,)
            ],),
            SizedBox(height: 6.h),
            BlocConsumer<PayBloc, PayState>(
              listener: (context, state) {
                if (state.isStatusLoading == false && state.serverStatus == true) {
                 serverStatus = true;
                }else{
                  serverStatus = false;
                }
              },
              builder: (context, state) {
                if (state.isStatusLoading == true) {
                  return const Center(child: CircularProgressIndicator());
                } else if (state.isStatusLoading == false && state.serverStatus == false) {
                  serverStatus = false;
                  return Padding(
                    padding: EdgeInsets.only(left: 16.h, right: 16.h),
                    child: Column(
                      children: [
                        const InfoWidget(
                          message: "Server is down, try again later.",
                          type: InfoWidgetType.error,),
                        SizedBox(height: 20.h),
                      ],
                    ),
                  );
                } else if (state.isStatusLoading == false && state.serverStatus == true) {
                  serverStatus = true;
                  return const SizedBox.shrink();
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
            BlocBuilder<GetWalletCubit, GetWalletState>(
              builder: (context, state) {
                if (state is GetWalletSuccessState) {
                  return Column(
                    children: [
                      Visibility(
                        visible: (state.walletEntity.otbBalance) > 0,
                        child: Padding(
                          padding: EdgeInsets.only(left: 16.h, right: 16.h),
                          child: InfoWidget(message: "₹${state.walletEntity
                              .otbBalance} credited to your PPI Wallet from last failed transaction. Redeem in your next order."),
                        ),
                      ),
                      SizedBox(height: 10.h),
                      Visibility(
                        visible: (state.walletEntity.faydaCoins) < 100,
                        child: Padding(
                          padding: EdgeInsets.only(left: 16.h, right: 16.h),
                          child: const InfoWidget(
                            message: "Minimum ₹100 required to redeem.",
                            type: InfoWidgetType.error,),
                        ),
                      ),
                      SizedBox(height: 20.h),
                    ],
                  );
                } else {
                  return const SizedBox.shrink();
                }
              },
            ),
            Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  children: [
                    SizedBox(
                      width: double.infinity,
                      child: OutlinedButton.icon(
                        iconAlignment: IconAlignment.end,
                        icon: Image.asset(
                          AppIcons.qrScan,
                          width: 18.w,
                          height: 18.h,
                          color: AppTheme.primaryColor,
                        ),
                        onPressed: () {
                          _scanBarcode();
                        },
                        label: const Text("Scan QR "),
                      ),
                    ),
                    SizedBox(height: 25.h),
                    BlocBuilder<RewardCalculatorBloc, RewardCalculatorState>(
                      builder: (context, state) => SearchableSingleSelectInput(
                        labelText: 'Select Store',
                        selectedValue: state.selectedStore?.name.capitalize(),
                        onTap: () => _showSearchableSelectSheet(context),
                        hintText: 'Select a store',
                        isRequired: true,
                      ),
                    ),
                    SizedBox(height: 25.h),
                    _CoinValueInput(),
                    SizedBox(height: 16.h),
                    BlocConsumer<PayBloc, PayState>(
                      listener: (context, payState) async {
                        if (payState.otpSuccess != null) {
                          final rewardState = context.read<RewardCalculatorBloc>().state;
                          final readData = sl<ReadSecureDataUseCase>();
                          final mobile = await readData(key: SharedPreferenceKeys.userPhone);
                          if (!context.mounted) return;
                          final result = await context.pushNamed<String?>(
                            AppRoutes.otpName,
                            pathParameters: {
                              'phoneNumber': "$mobile",
                            },
                            queryParameters: {
                              'type': 'transaction',
                              'otpRequestId': payState.otpRequestId,
                              'merchantDetailId': rewardState.selectedStore?.merchantId,
                              "amount": payState.coinValue,
                            },
                          );

                          if (!context.mounted) return;

                          if (result == 'success') {
                            showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (BuildContext context) => SuccessPopup(
                                  coins: num.parse(payState.coinValue ?? "0"),
                                  message: "You just paid fayda coins to ${rewardState.selectedStore?.name.capitalize()} successfully. Keep shopping",
                                  onClose: () {
                                    Navigator.of(context).pop();
                                    Navigator.of(context).pop();
                                  },
                                ));
                          } else if(result == 'failure') {
                            showDialog(
                                context: context,
                                barrierDismissible: false,
                                builder: (BuildContext context) => FailedPopup(
                                  message: "You just paid fayda coins to ${rewardState.selectedStore?.name.capitalize()} successfully. Keep shopping",
                                  onClose: () {
                                    Navigator.of(context).pop();
                                    Navigator.of(context).pop();
                                  },
                                ));
                          }
                        }
                        else{

                        }
                      },
                      builder: (context, state) {
                        final rewardState = context.read<RewardCalculatorBloc>().state;
                        return RoundButton(
                          text: 'Get OTP',
                          isLoading: state.isWalletCreatingLoading ?? false,
                          onPressed: serverStatus ?
                          state.isWalletCreatingLoading ?? false || (state.coinValue ?? "").isEmpty || rewardState.selectedStore == null || (state.coinsError ?? "").isNotEmpty ? null : () {
                            context.read<PayBloc>().add(const SentOtp("TRANSACTION_OTP"));
                          } : null,
                        );
                      }
                    ),
                  ],
                )
            ),
            SizedBox(height: 60.h),
            const NeedHelpCard(),
            SizedBox(height: 16.h),
            const AppFooter(),
            ],
          ),
        ),
      ),
    );

  void _scanBarcode() async {
    final scannedBarcode = await showDialog<String>(
      context: context,
      builder: (context) => const ScannerDialog(),
    );
    if (!mounted) return;
    if (scannedBarcode != null && scannedBarcode.isNotEmpty) {
      try {
        final encryptionService = sl<EncryptionService>();
        Map<String, dynamic> jsonData;
        
        try {
          jsonData = encryptionService.decryptJson(scannedBarcode);
        } catch (decryptError) {
          try {
            jsonData = jsonDecode(scannedBarcode) as Map<String, dynamic>;
          } catch (jsonError) {
            ToastUtils.showErrorToast(
              message: 'Invalid QR code format. Please scan a valid store QR code.',
            );
            return;
          }
        }
        
        // Extract storeName and merchantId
        final storeName = jsonData['storeName'] as String?;
        final merchantId = jsonData['merchantId'] as String?;
        
        // Validate required fields
        if (storeName == null || storeName.isEmpty) {
          ToastUtils.showErrorToast(message: 'Invalid QR code: Store name is missing');
          return;
        }
        
        if (merchantId == null || merchantId.isEmpty) {
          ToastUtils.showErrorToast(message: 'Invalid QR code: Merchant ID is missing');
          return;
        }
        
        // Create Store object from scanned data
        // Using merchantId as storeId since QR doesn't provide separate storeId
        // Empty categories list since QR doesn't provide category information
        final scannedStore = Store(
          name: storeName,
          storeId: merchantId,
          merchantId: merchantId,
          categories: const [],
        );

        context.read<RewardCalculatorBloc>().add(StoreSelected(scannedStore));

        ToastUtils.showSuccessToast(message: 'Store selected: $storeName');
      } catch (e) {
        ToastUtils.showErrorToast(message: 'Failed to process QR code: ${e.toString()}');
      }
    }
  }

}

class _CoinValueInput extends StatelessWidget {
  @override
  Widget build(BuildContext context) =>  BlocBuilder<GetWalletCubit, GetWalletState>(
  builder: (context, walletState) {
    if (walletState is GetWalletSuccessState) {
      return BlocBuilder<PayBloc, PayState>(
        buildWhen: (p, c) =>
        p.coinValue != c.coinValue || p.coinsError != c.coinsError,
        builder: (context, state) =>
            ControlledTextField(
              value: state.coinValue ?? "",
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              inputFormatters: [DecimalInputFormatter()],
              onChanged: (value) =>
                  context.read<PayBloc>().add(
                  CoinValueChanged(value, walletState.walletEntity.faydaCoins + walletState.walletEntity.otbBalance)),
              decoration: InputDecoration(
                labelText: 'Enter Fayda Coins (to be Transferred)',

                errorText: state.coinsError == "" ? null : state.coinsError,
                counterText: "",),
            ),
      );
    }else{
      return const SizedBox.shrink();
    }
  }
);
}
class DecimalInputFormatter extends TextInputFormatter {
  @override
  TextEditingValue formatEditUpdate(
      TextEditingValue oldValue, TextEditingValue newValue) {
    final text = newValue.text;

    if (text.isEmpty) {
      return newValue;
    }

    final regExp = RegExp(r'^\d*(?:[.]\d{0,2})?$');

    if (regExp.hasMatch(text)) {
      return newValue;
    }
    return oldValue;
  }
}


void _showSearchableSelectSheet(BuildContext context) {
  context.read<RewardCalculatorBloc>().add(const FetchStores(searchQuery: "", from: 'pay'));

  showModalBottomSheet(
    context: context,
    isScrollControlled: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(16.r)),
    ),
    builder: (_) => BlocProvider.value(
      value: BlocProvider.of<RewardCalculatorBloc>(context),
      child: const SearchableSheetContent(),
    ),
  );
}


class ScannerDialog extends StatefulWidget {
  const ScannerDialog({super.key});

  @override
  State<ScannerDialog> createState() => _ScannerDialogState();
}

class _ScannerDialogState extends State<ScannerDialog> {
  final MobileScannerController _scannerController = MobileScannerController();
  bool _isScanCompleted = false;

  @override
  void dispose() {
    _scannerController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => AlertDialog(
    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
    title: const Text('Scan QR', textAlign: TextAlign.center),
    content: SizedBox(
      width: 300,
      height: 300,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(12),
        child: Stack(
          children: [
            MobileScanner(
              controller: _scannerController,
              onDetect: (capture) {
                if (!_isScanCompleted) {
                  final barcodes = capture.barcodes;
                  if (barcodes.isNotEmpty) {
                    final code = barcodes.first.rawValue;
                    if (code != null) {
                      setState(() { _isScanCompleted = true; });
                      Navigator.pop(context, code);
                    }
                  }
                }
              },
            ),
            // Simple overlay to guide the user
            Center(
              child: Container(
                width: 200,
                height: 200,
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.white.withOpacity(0.7), width: 4),
                  borderRadius: BorderRadius.circular(12),
                ),
              ),
            )
          ],
        ),
      ),
    ),
    actionsAlignment: MainAxisAlignment.center,
    actions: [
      TextButton(
        onPressed: () => Navigator.pop(context),
        child: const Text('Cancel'),
      ),
    ],
  );
}