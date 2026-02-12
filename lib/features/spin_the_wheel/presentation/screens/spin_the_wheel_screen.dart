import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/helper/confetti/confetti_helper.dart' deferred as confetti_helper;
import '../../../../core/helper/confetti/coupons_confetti.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../core/utils/dialog_utils.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/round_button.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../bloc/spin_wheel_bloc.dart';
import '../widgets/better_luck_dialog.dart';
import '../widgets/fortune_wheel_widget.dart';
import './question_screen.dart';

class SpinTheWheelDialogContent extends StatelessWidget {
  const SpinTheWheelDialogContent({super.key});

  @override
  Widget build(BuildContext context) => const AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      content: SizedBox(
        width: double.maxFinite,
        height: double.maxFinite,
        child: SpinTheWheelScreen(),
      ),
    );
}

class SpinTheWheelScreen extends StatelessWidget {
  const SpinTheWheelScreen({super.key});

  static Future<void> _ensureSpinPlayedStatusSaved() async {
    try {
      final readData = sl<ReadSecureDataUseCase>();
      final saveData = sl<SaveSecureDataUseCase>();
      
      final spinConfigId = await readData(key: SharedPreferenceKeys.spinConfigId);
      if (spinConfigId != null && spinConfigId.isNotEmpty) {
        await saveData(
          key: SharedPreferenceKeys.spinPlayed(spinConfigId),
          value: 'true',
        );
        await saveData(
          key: SharedPreferenceKeys.spinDialogDismissed(spinConfigId),
          value: 'true',
        );

        await Future.delayed(const Duration(milliseconds: 300));
        
        final verifyValue = await readData(
          key: SharedPreferenceKeys.spinPlayed(spinConfigId),
        );

        if (verifyValue != 'true') {
          await saveData(
            key: SharedPreferenceKeys.spinPlayed(spinConfigId),
            value: 'true',
          );
          await Future.delayed(const Duration(milliseconds: 200));
        }
      }
    } catch (e) {
      if (kDebugMode) {
        print('Error ensuring spin played status: $e');
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery
        .of(context)
        .size
        .height;
    late OverlayEntry entry;
    return BlocProvider(
      create: (context) =>
      sl<SpinWheelBloc>()..add(LoadSpinWheelData()),
      child: ScreenWrapper(
        backgroundColor: Colors.transparent,
        child: BlocConsumer<SpinWheelBloc, SpinWheelState>(
          listener: (context, state) async {
            if (state is SpinWheelShowQuestion) {
              await DialogUtils.showCustomBlurredDialog<String>(
                context: context,
                contentWidget: BlocProvider.value(
                  value: BlocProvider.of<SpinWheelBloc>(context),
                  child: QuestionScreenDialogContent(question: state.question,
                    pointsEarned: state.pointsEarned,),
                ),
              );
            } else if (state is SpinWheelShowPrize) {
              await _ensureSpinPlayedStatusSaved();
              await Future.delayed(const Duration(milliseconds: 500));

              if (context.mounted) {
                final notifier = sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier);
                notifier.value++;
              }
              
              await confetti_helper.loadLibrary();
              WidgetsBinding.instance.addPostFrameCallback((_) {
                entry =  confetti_helper.ConfettiBaseScreen.showRewardDialog(
                    context: context, screen: CouponsConfetti(
                  coins: num.parse(state.prize.value.toString()),
                  coupons: 0,
                  isFromSpin: true,
                  onClose: () async {
                    try {
                      // Remove the overlay entry first
                      if (entry.mounted) {
                        entry.remove();
                      }
                      await Future.delayed(const Duration(milliseconds: 100));
                      if (context.mounted) {
                        while (context.canPop() && Navigator.of(context).canPop()) {
                          context.pop('spin_completed');
                        }
                      }
                    } catch (e) {
                      if (context.mounted && context.canPop()) {
                        context.pop('spin_completed');
                      }
                    }
                  },));
              });
            } else if (state is SpinWheelSkipped) {
              if (context.canPop()) context.pop();
            } else if (state is SpinWheelError) {
              ToastUtils.showErrorToast(message:  state.message);
              context.pop();
            } else if (state is SpinWheelShowBetterLuck) {
              showDialog(
                context: context,
                builder: (_) => const BetterLuckDialog(),
                barrierDismissible: false,
              ).then((_) async {
                if (context.mounted && context.canPop()) {
                  context.pop('spin_completed');
                }
                await Future.delayed(const Duration(milliseconds: 2000));
                if (context.mounted) {
                  final notifier = sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier);
                  notifier.value++;
                }
              });
            }else if(state is SpinWheelLoaded){
              if(state.status != "live"){
                showDialog(
                  context: context,
                  builder: (_) => const BetterLuckDialog(),
                  barrierDismissible: false,
                ).then((_) {
                  if (context.mounted && context.canPop()) {
                    context.pop();
                  }
                });
              }
            }
          },
          builder: (context, state) {
            // Don't show loader when prize is being shown - the success dialog handles the UI
            if (state is SpinWheelShowPrize) {
              return const SizedBox.shrink();
            }
            
            if (state is SpinWheelLoaded) {
              final isSpinning = state.isSpinning;
              final showWinnerAnimation = state.showWinnerAnimation;
              if(state.status == "live"){
                return Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text("Spin & Win",
                        style: Theme
                            .of(context)
                            .textTheme
                            .labelSmall
                            ?.copyWith(
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                          fontSize: 24,
                        )),
                    Expanded(
                      child: Stack(
                        children: [
                          Positioned(
                              left: 0,
                              right: 0,
                              bottom: -screenHeight * 0.02,
                              child: Opacity(
                                  opacity: 0.5,
                                  child: Image.asset(
                                      "assets/images/spin_wheel_bg.webp"))),
                          Positioned(
                            top: 0,
                            left: 0,
                            right: 0,
                            bottom: screenHeight * 0.04,
                            child: Center(
                              child: FortuneWheelWidget(
                                items: state.items.items,
                                onSpinEnd: (selectedItem, index) {
                                  context.read<SpinWheelBloc>().add(
                                      WheelSpinCompleted(
                                          selectedItem, index,
                                          state.questionEntity));
                                },
                                winnerIndexFromBloc: state.winnerIndex,
                                onSpinStart: () {
                                  context.read<SpinWheelBloc>().add(
                                      SpinWheelTapped());
                                },
                              ),
                            ),
                          ),
                          Positioned(
                            left: 0,
                            right: 0,
                            bottom: 0,
                            child: Visibility(
                              visible: showWinnerAnimation,
                              child: Column(
                                children: [
                                  Text(
                                    'FaydaMX Secret bonus unlocked!',
                                    textAlign: TextAlign.center,
                                    style: Theme
                                        .of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      fontSize: 14,
                                    ),
                                  ),
                                  SizedBox(height: screenHeight * 0.01),
                                  Text(
                                    'You are just a step away from your prize. Answer one question correctly to claim.',
                                    textAlign: TextAlign.center,
                                    maxLines: 2,
                                    style: Theme
                                        .of(context)
                                        .textTheme
                                        .headlineMedium
                                        ?.copyWith(
                                      fontWeight: FontWeight.w700,
                                      color: Colors.white,
                                      fontSize: 10,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                    RoundButton(
                      text: showWinnerAnimation ? "Next" : "Tap to Spin",
                      onPressed: isSpinning
                          ? null
                          : () {
                        if (showWinnerAnimation) {
                          if(state.questionEntity.questionText.isNotEmpty){
                            context
                                .read<SpinWheelBloc>()
                                .add(ProceedToQuestion());
                          }else{
                            ToastUtils.showErrorToast();
                            context.pop();
                          }
                        } else {
                          context
                              .read<SpinWheelBloc>()
                              .add(SpinWheelTapped());
                        }
                      },
                    ),
                    SizedBox(height: screenHeight * 0.02),
                    InkWell(
                      onTap: () =>
                          context.read<SpinWheelBloc>().add(SkipWheelTapped()),
                      child: Text(
                        'Skip & Quit',
                        style: Theme
                            .of(context)
                            .textTheme
                            .headlineMedium
                            ?.copyWith(
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                          fontSize: 16,
                        ),
                      ),
                    ),
                    SizedBox(height: screenHeight * 0.02),
                  ],
                );
              }else{
                return const Text("Better Luck Next time");
              }
            }
            return const Center(child: CircularProgressIndicator());
          },
        ),
      ),
    );
  }
}


