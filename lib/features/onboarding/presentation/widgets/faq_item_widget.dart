import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/theme/app_theme.dart';
import '../../domain/entities/faq_entity.dart';

class FaqItemWidget extends StatefulWidget {
  final FaqEntity faq;

  const FaqItemWidget({required this.faq, super.key});

  @override
  State<FaqItemWidget> createState() => _FaqItemWidgetState();
}

class _FaqItemWidgetState extends State<FaqItemWidget> {
  bool _isExpanded = false;

  @override
  Widget build(BuildContext context) => Container(
      decoration: BoxDecoration(
        color: AppTheme.white,
        borderRadius: BorderRadius.circular(10.r),
        boxShadow: const [
          BoxShadow(
            color: Color(0x14000000),
            offset: Offset(0, 4),
            blurRadius: 20,
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
        ),
        child: ExpansionTile(
          title: Text(
            widget.faq.question,
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
                color: AppTheme.textBlack,
                fontWeight: FontWeight.w500,
                fontSize: 14.sp
            ),
          ),
          onExpansionChanged: (bool expanded) {
            setState(() {
              _isExpanded = expanded;
            });
          },
          children: <Widget>[
            Padding(
              padding: EdgeInsets.only(bottom: 10.h,right: 16.w,left: 16.w),
              child: Text(widget.faq.answer,style: Theme.of(context).textTheme.labelSmall?.copyWith(
                  color: AppTheme.greyText,
                  fontWeight: FontWeight.w500,
                  fontSize: 13.sp
              ),),
            ),
          ],
        ),
      ),
    );
}