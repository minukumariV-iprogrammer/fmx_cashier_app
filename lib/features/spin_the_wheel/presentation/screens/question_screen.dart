import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/round_button.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../domain/entities/question_entity.dart';
import '../bloc/spin_wheel_bloc.dart';
import '../widgets/custom_app_bar.dart';
import '../widgets/custom_radio.dart';


class QuestionScreenDialogContent extends StatelessWidget {
  final QuestionEntity question;
  final String pointsEarned;
  const QuestionScreenDialogContent({required this.question, required this.pointsEarned, super.key});

  @override
  Widget build(BuildContext context) => AlertDialog(
      backgroundColor: Colors.transparent,
      insetPadding: EdgeInsets.zero,
      content: SizedBox(
        width: double.maxFinite,
        height: double.maxFinite,
        child: QuestionScreenWidget(question: question,pointsEarned: pointsEarned,),
      ),
    );
}


class QuestionScreenWidget extends StatefulWidget {
  final QuestionEntity question;
  final String pointsEarned;
  const QuestionScreenWidget({
    required this.question, required this.pointsEarned, super.key
  });

  @override
  State<QuestionScreenWidget> createState() => _QuestionScreenWidgetState();
}

class _QuestionScreenWidgetState extends State<QuestionScreenWidget> {
  String? _selectedOption;

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final screenWidth = MediaQuery.of(context).size.width;
    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.transparent,
        statusBarIconBrightness: Brightness.light,
      ),
      child: ScreenWrapper(
        backgroundColor: Colors.transparent,
        appBar: CustomAppBar(
          title: "Play & Win",
          onBackPressed: () {
            if (GoRouter.of(context).canPop()) {
              context.pop();
              context.pop();
            }
          },
          rewardPoints: widget.pointsEarned,
        ),
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.01),
          child: Center(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: <Widget>[
                Stack(
                  clipBehavior: Clip.none,
                  children: [
                    Positioned(
                      left: 0,
                      bottom: -30,
                      right: 0,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.06),
                        child: Container(
                          height: 100, // Give height to the container
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: AppTheme.questionColorOne),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      bottom: -15,
                      right: 0,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.03),
                        child: Container(
                          height: 100, // Give height to the container
                          decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: AppTheme.questionColorTwo),
                        ),
                      ),
                    ),
                    // Main content container
                    Container(
                      decoration: BoxDecoration(borderRadius: BorderRadius.circular(20),color: AppTheme.backgroundColor),
                      padding: const EdgeInsets.all(20),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Question',
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontWeight: FontWeight.bold,
                              fontSize: 16.0,
                              color: Colors.black87,
                            ),
                          ),
                          const SizedBox(height: 15.0),
                          Text(
                            widget.question.questionText,
                            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                              fontSize: 17.0,
                              color: Colors.black87,
                              fontWeight: FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 20.0),
                          ListView.separated(
                            shrinkWrap: true,
                            physics: const NeverScrollableScrollPhysics(),
                            padding: EdgeInsets.zero,
                            itemCount: widget.question.questionOptions.length,
                            separatorBuilder: (context, index) => const SizedBox(height: 12.0),
                            itemBuilder: (context, index) {
                              final option = widget.question.questionOptions[index];
                              final displayPrefix = String.fromCharCode('A'.codeUnitAt(0) + index);
                              final optionDisplayLabel = "$displayPrefix. $option";

                              return GestureDetector(
                                onTap: () {
                                  setState(() {
                                    _selectedOption = option;
                                  });
                                },
                                child: Container(
                                  height: 45.h,
                                  padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 8.0),
                                  decoration: BoxDecoration(
                                    color: Colors.white,
                                    borderRadius: BorderRadius.circular(15),
                                    border: Border.all(
                                      color: _selectedOption == option
                                          ? AppTheme.color3ABE19
                                          : Colors.grey.shade300,
                                      width: 1.5,
                                    ),
                                    boxShadow: [
                                      BoxShadow(
                                        color: Colors.grey.withValues(alpha:0.1),
                                        spreadRadius: 1,
                                        blurRadius: 3,
                                        offset: const Offset(0, 2),
                                      ),
                                    ],
                                  ),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: <Widget>[
                                      Expanded(
                                        child: Text(
                                          optionDisplayLabel,
                                          style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                            fontSize: 15.0,
                                            color: _selectedOption == option ? AppTheme.color3ABE19 : Colors.black87,
                                            fontWeight: _selectedOption == option ? FontWeight.w600 : FontWeight.normal,
                                          ),
                                        ),
                                      ),
                                      CustomRadioWithTick(
                                        value: option,
                                        groupValue: _selectedOption,
                                        onChanged: (String? value) {
                                          setState(() {
                                            _selectedOption = value;
                                          });
                                        },
                                      ),
                                    ],
                                  ),
                                ),
                              );
                            },
                          ),
                          const SizedBox(height: 20.0),
                          Container(
                            padding: const EdgeInsets.only(left: 12.0,right: 12),
                            child: Row(
                              children: <Widget>[
                                Image.asset(
                                  'assets/images/lightbulb.webp',
                                  width: 24,
                                  height: 24,),
                                const SizedBox(width: 5.0),
                                Expanded(
                                  child: Text(
                                    widget.question.correctAnswerInfo ?? "No hint available.",
                                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                                      fontSize: 10,
                                      color: Colors.black54,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
                SizedBox(height: screenHeight * 0.05),
                RoundButton(
                  text: "Done",
                  onPressed: _selectedOption == null
                      ? null
                      : () {
                    context.read<SpinWheelBloc>().add(
                      AnswerSubmitted(
                        question: widget.question,
                        selectedOptionId: _selectedOption!,
                        coinsValue: widget.pointsEarned
                      ),
                    );
                    context.pop();
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

}
