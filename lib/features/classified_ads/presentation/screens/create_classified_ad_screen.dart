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
import '../bloc/create_ad/create_ad_bloc.dart';
import '../widgets/create_ad_form.dart';

class CreateClassifiedAdScreen extends StatefulWidget {
  const CreateClassifiedAdScreen({super.key});

  @override
  State<CreateClassifiedAdScreen> createState() => _CreateClassifiedAdScreenState();
}

class _CreateClassifiedAdScreenState extends State<CreateClassifiedAdScreen> {
  @override
  void initState() {
    context.read<CreateAdBloc>().add(LoadPreData());
    super.initState();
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
                Text('Create Classified Ad',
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
          BlocConsumer<CreateAdBloc, CreateAdState>(
            listener: (context, state) async {
              await confetti_helper.loadLibrary();
              if (state.status == FormStatus.success) {
                WidgetsBinding.instance.addPostFrameCallback((_) {
                  entry =  confetti_helper.ConfettiBaseScreen.showRewardDialog(
                      context: context, screen: SuperbConfetti(
                    jobId: state.jobId,
                    onClose: () {
                    context.pushReplacement(AppRoutes.classifiedMyRequestAdScreen);
                    entry.remove();
                  },));
                });
              } else if (state.status == FormStatus.failure) {
               // ToastUtils.showErrorToast();
              } else if (state.status == FormStatus.invalid) {
                ToastUtils.showToast(message: "Please fill all required fields.");
              }
            },
            builder: (context, state)=> const Expanded(child: CreateAdForm()),

          ),
        ],
      ),
    );
  }
}