import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../bloc/help/help_support_bloc.dart';
import '../widgets/faq_item_widget.dart';

class FrequentlyAskedQuestions extends StatelessWidget {
  const FrequentlyAskedQuestions({super.key});

  @override
  Widget build(BuildContext context) => ScreenWrapper(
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
                Text('Frequently Asked Questions',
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
          Expanded(
            child: BlocProvider(
              create: (_) => sl<HelpSupportBloc>()..add(GetFaqsEvent()),
              child: BlocBuilder<HelpSupportBloc, HelpSupportState>(
                builder: (context, state) {
                  if (state is HelpSupportLoading) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (state is FaqLoaded) {
                    return ListView.separated(
                      itemCount: state.faqs.length,
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      itemBuilder: (context, index) => FaqItemWidget(faq: state.faqs[index]),
                      separatorBuilder: (context, index) => SizedBox(height: 10.h,),
                    );
                  } else if (state is HelpSupportError) {
                    ToastUtils.showErrorToast();
                    context.pop();
                    return const SizedBox();
                  }
                  return const SizedBox();
                },
              ),
            ),
          ),
        ],
      ),
    );
}
//Frequently Asked Questions