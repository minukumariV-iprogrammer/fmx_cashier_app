import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/round_button.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../bloc/language_bloc.dart';

class LanguageSelectionScreen extends StatefulWidget {
  const LanguageSelectionScreen({super.key});

  @override
  State<LanguageSelectionScreen> createState() => _LanguageSelectionScreenState();
}

class _LanguageSelectionScreenState extends State<LanguageSelectionScreen> {
  bool? isFromOnboarding;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    isFromOnboarding = GoRouterState.of(context).extra as bool?;

  }
  @override
  Widget build(BuildContext context) => ScreenWrapper(
      child: BlocConsumer<LanguageBloc, LanguageState>(
        listener: (context, state) {
          if (state is LanguageSelected) {
            if(isFromOnboarding == true){
              context.push(AppRoutes.login);
            }else{
              context.pop();
            }
          } else if (state is LanguageError) {
            ToastUtils.showErrorToast();
          }
        },
        builder: (context, state) {
          if (state is LanguageLoading && state is! LanguageSelected) {
            return const Center(child: CircularProgressIndicator());
          }
          return LayoutBuilder(
            builder: (context, constraints) => Padding(
                padding: EdgeInsets.symmetric(horizontal: 20.w),
                child: Stack(
                  children: <Widget>[
                    Positioned(
                      top: 200.h,
                      left: 0,
                      right: 0,
                      child: Center(
                        child: Padding(
                          padding: EdgeInsets.symmetric(vertical: 20.h),
                          child: Image.asset(
                            'assets/images/language_selection_header.webp',
                            width: 290.w,  // Scaled width
                            height: 250.h,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      left: 0,
                      right: 0,
                      bottom: 0,
                      child: Padding(
                        padding: EdgeInsets.only(top: 20.h, bottom: 20.h),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisSize: MainAxisSize.min,
                          children: <Widget>[
                            Text(
                              "Select Language",
                              style: Theme.of(context).textTheme.headlineSmall,
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 10.h),
                            Text(
                              'अपनी पसंदीदा भाषा का चयन करे',
                              style: Theme.of(context).textTheme.bodyMedium?.copyWith(letterSpacing: 0),
                              textAlign: TextAlign.center,
                            ),
                            SizedBox(height: 30.h),
                            RoundButton(
                              text: "English",
                              onPressed: () {
                                context.read<LanguageBloc>().add(const SelectLanguage('en'));
                              },
                              isOutlined: true,
                            ),
                            RoundButton(
                          text: 'हिन्दी',
                          onPressed: () {
                           context.read<LanguageBloc>().add(const SelectLanguage('hi'));
                          },
                          isOutlined: true,
                        ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
          );
        },
      ),
    );
}