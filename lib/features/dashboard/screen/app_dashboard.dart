import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/service_locator.dart';
import '../../../core/widgets/screen_wrapper.dart';
import '../../deals/presentation/screens/deals_page.dart';
import '../../deals/presentation/screens/fayda_store_page.dart';
import '../../home/presentation/pages/home_page.dart';

import '../cubit/bottom_nav_cubit.dart';
import '../widgets/custom_bottom_nav_bar.dart';

class AppDashboard extends StatelessWidget {
  const AppDashboard({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider(
    create: (_) => sl<BottomNavCubit>(),
    child: const _AppDashboardView(),
  );
}

class _AppDashboardView extends StatelessWidget {
  const _AppDashboardView();

  List<Widget> _pages(BottomNavState state) => [
    const HomeScreen(),
    if (state is BottomNavDealPageNav)
      DealsPageView(
        selectedSubTabIndex: state.subTabIndex,
        selectedTabIndex: state.selectedIndex,
      )
    else
      const DealsPageView(),
    if (state is BottomNavFaydaPageNav)
      FaydaStorePageView(
        categoryId: state.categoryId,
        categoryIdIndex: state.categoryIdIndex + 1,
      )
    else
      const FaydaStorePageView(),

  ];

  @override
  Widget build(BuildContext context) =>
  BlocConsumer<BottomNavCubit, BottomNavState>(
    listener: (context, state) async {
    },
    builder: (context, state) {
      var displayIndex = state.selectedIndex;

      final pages = _pages(state);
      if (displayIndex < 0 || displayIndex >= pages.length) {
        displayIndex = 0;
      }

      return ScreenWrapper(
        bottomNavigationBar: CustomBottomNavBar(
          items: CustomBottomNavBar.defaultItems,
          selectedItemColor: Theme.of(context).primaryColor,
          unselectedItemColor: Colors.grey.shade600,
        ),
        child: PopScope(
          canPop: false,
          onPopInvokedWithResult: (bool didPop, dynamic result) {
            if (didPop) {
              return;
            }

            final bottomNavCubit = context.read<BottomNavCubit>();
            if (bottomNavCubit.state.selectedIndex != 0) {
              bottomNavCubit.changePage(0);
            } else {
              SystemNavigator.pop();
            }
          },
          child: pages[displayIndex],
        ),
      );
    },
  );
}