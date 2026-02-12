import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../core/constants/shared_preference_keys.dart';
import '../../../core/di/service_locator.dart';
import '../../../core/navigation/app_routers.dart';
import '../../../core/theme/app_theme.dart';
import '../../../core/usecase/read_secure_data_usecase.dart';
import '../../pay/presentation/widgets/verification_popup.dart';
import '../cubit/bottom_nav_cubit.dart';
import '../models/nav_item_model.dart';
import 'center_nav_button_widget.dart';
import 'curved_nav_painter.dart';
import 'nav_bar_item_widget.dart';

class CustomBottomNavBar extends StatelessWidget {
  // ... (Your existing properties and constructor are fine)
  final List<NavItemModel> items;
  final double height;
  final double centerButtonSize;
  final Color navBarColor;
  final Color selectedItemColor;
  final Color unselectedItemColor;

   double navBarHeight = 75.h;
   double fabSize = 70.r;
   late double notchMargin = fabSize * 0.23;
   late double fabTopOffset = fabSize * 20;

  static final List<NavItemModel> defaultItems = [
    NavItemModel(id: 0, label: 'Home', iconData: "assets/images/bottom_home.webp", ),
    NavItemModel(id: 1, label: 'Deals', iconData: "assets/images/bottom_deals.webp"),
    NavItemModel(id: 2, label: 'Stores', iconData: "assets/images/bottom_stores.webp"),
    NavItemModel(id: 3, label: 'Refer Now', iconData: "assets/images/bottom_refer.webp"),
  ];


   CustomBottomNavBar({
    required this.items, super.key,
    this.height = 70.0,
    this.centerButtonSize = 69.0,
    this.navBarColor = Colors.white,
    this.selectedItemColor = const Color(0xFF0038FF), // Default selected blue
    this.unselectedItemColor = Colors.grey,
  });

  Future<void> _handlePayButtonTap(BuildContext context) async {
    final readData = sl<ReadSecureDataUseCase>();
    final kycStatus = await readData(key: SharedPreferenceKeys.kycStatus);
    final name = await readData(key: SharedPreferenceKeys.userName);
    final pan = await readData(key: SharedPreferenceKeys.userPan);
    final email = await readData(key: SharedPreferenceKeys.userEmail);
    final dateOfBirth = await readData(key: SharedPreferenceKeys.userDateOfBirth);
    final walletExists = await readData(key: SharedPreferenceKeys.walletExists);

    if (walletExists == "true") {
      if (kycStatus == "0" || kycStatus == "") {
        if (context.mounted) {
          showDialog(
            context: context,
            builder: (BuildContext context) => const VerificationPopup(
              type: "kyc",
              walletExist: true,
            ),
          );
        }
      } else {
        if (context.mounted) {
          context.push(AppRoutes.pay);
        }
      }
    } else {
      if (name == null ||
          pan == null ||
          email == null ||
          dateOfBirth == null ||
          name.isEmpty ||
          pan.isEmpty ||
          email.isEmpty ||
          dateOfBirth.isEmpty) {
        if (context.mounted) {
          showDialog(
            context: context,
            builder: (BuildContext context) => const VerificationPopup(
              type: "verification",
              walletExist: false,
            ),
          );
        }
      } else {
        if (kycStatus == "0" || kycStatus == "") {
          if (context.mounted) {
            showDialog(
              context: context,
              builder: (BuildContext context) => const VerificationPopup(
                type: "kyc",
                walletExist: false,
              ),
            );
          }
        }
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final navCubit = BlocProvider.of<BottomNavCubit>(context);
    return BlocBuilder<BottomNavCubit, BottomNavState>(
      builder: (context, state) => Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              color: Colors.transparent,
              height: navBarHeight + fabSize * 0.6,
              child: Stack(
                clipBehavior: Clip.none,
                alignment: Alignment.bottomCenter,
                children: <Widget>[
                  // Shadow and Shape Container
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: navBarHeight,
                    child: Container(
                      decoration: BoxDecoration(
                        color: Colors.transparent,
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withValues(alpha:0.15),
                            blurRadius: 20,
                            offset: const Offset(0, -5),
                          ),
                        ],
                      ),
                      child: CustomPaint(
                        size: Size(MediaQuery.of(context).size.width, navBarHeight,),
                        painter: CurvedNavPainter(
                          color: navBarColor,
                          fabSize: fabSize,
                          notchMargin: notchMargin,
                        ),
                      ),
                    ),
                  ),

                  // Navigation Items (This remains the same)
                  Positioned(
                    left: 0,
                    right: 0,
                    bottom: 0,
                    height: 80.h,
                    child: Padding(
                      padding: EdgeInsets.symmetric(horizontal: (height * 0.1).w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: <Widget>[
                          NavBarItemWidget(
                            item: items[0],
                            isSelected: state.selectedIndex == items[0].id,
                            onTap: () => navCubit.changePage(items[0].id),
                            selectedColor: selectedItemColor,
                            unselectedColor: unselectedItemColor,
                          ),
                          NavBarItemWidget(
                            item: items[1],
                            isSelected: state.selectedIndex == items[1].id,
                            onTap: () => navCubit.changePage(items[1].id),
                            selectedColor: selectedItemColor,
                            unselectedColor: unselectedItemColor,
                          ),
                          SizedBox(width: (centerButtonSize * 1.2).w),
                          NavBarItemWidget(
                            item: items[2],
                            isSelected: state.selectedIndex == items[2].id,
                            onTap: () => navCubit.changePage(items[2].id),
                            selectedColor: selectedItemColor,
                            unselectedColor: unselectedItemColor,
                          ),
                          NavBarItemWidget(
                            item: items[3],
                            isSelected: state.selectedIndex == items[3].id,
                            onTap: () => navCubit.changePage(items[3].id),
                            selectedColor: selectedItemColor,
                            unselectedColor: unselectedItemColor,
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Center Pay Button
                  // Positioned to be centered horizontally and slightly above the nav bar
                  Positioned(
                    top: 20,
                    child: CenterNavButtonWidget(
                      size: fabSize,
                      onTap: () {
                        _handlePayButtonTap(context);
                      },
                    ),
                  ),
                ],
              ),
            ),
            Container(
              height: Platform.isIOS ? 5.h :MediaQuery.viewPaddingOf(context).bottom,
              color: AppTheme.white,
            )
          ],
        ),
    );
  }
}