import 'package:flutter/material.dart';

import '../../../../core/theme/app_theme.dart'; // For clamp

// The Custom AppBar Widget
class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {
  final String title;
  final VoidCallback? onBackPressed;
  final String rewardPoints;
  // You can add more parameters like actions, background color etc.

  const CustomAppBar({
    required this.title, super.key,
    this.onBackPressed,
    this.rewardPoints = "0",
  });

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final rewardContainerHorizontalPadding = (screenWidth * 0.025).clamp(8.0, 12.0);
    final rewardContainerVerticalPadding = (screenWidth * 0.012).clamp(4.0, 6.0);
    final spaceBetweenTextAndCoin = (screenWidth * 0.01).clamp(3.0, 6.0);
    final cornerRadius = (screenWidth * 0.015).clamp(4.0, 8.0);


    return AppBar(
      backgroundColor: Colors.transparent,
      elevation: 0,
      leading: onBackPressed != null
          ? IconButton(
        icon: const Icon(Icons.arrow_back, color: Colors.white ,size: 16,),
        onPressed: onBackPressed,
        padding: EdgeInsets.zero,
        tooltip: 'Back',
      )
          : null, // No leading icon if onBackPressed is not provided
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.w500
        ),
        overflow: TextOverflow.ellipsis,
      ),
      titleSpacing: -10,
      centerTitle: false,
      actions: <Widget>[
        Padding(
          padding: EdgeInsets.only(right: (screenWidth * 0.02).clamp(8.0,16.0)),
          child: Container(
            padding: EdgeInsets.symmetric(
              horizontal: rewardContainerHorizontalPadding,
              vertical: rewardContainerVerticalPadding,
            ),
            decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [
                    Color(0xFFE0F2F1),
                    Color(0xFF9FFD88),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(cornerRadius),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha:0.05),
                    blurRadius: 1,
                    offset: const Offset(0, 1),
                  )
                ]),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: <Widget>[
                Text(
                  "+$rewardPoints",
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppTheme.greyText,
                      fontSize: 12,
                      fontWeight: FontWeight.w600
                  ),
                ),
                SizedBox(width: spaceBetweenTextAndCoin),
                Image.asset(
                  'assets/images/mx_coin.webp', // Ensure this asset is in your project
                  width:  16,
                  height: 16,
                ),
              ],
            ),
          ),
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}