import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/round_button.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../bloc/profile/profile_bloc.dart';
import '../widgets/header_section.dart';
import '../widgets/menu_list.dart';
import '../widgets/services_grid.dart';

class ProfileScreen extends StatefulWidget{
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> with RouteAware{

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    final route = ModalRoute.of(context);
    if (route is PageRoute) {
      routeObserver.subscribe(this, route);
    }
  }

  @override
  void dispose() {
    routeObserver.unsubscribe(this);
    super.dispose();
  }

  @override
  void didPopNext() {
    context.read<ProfileBloc>().add(FetchUserDetails());
  }

  @override
  Widget build(BuildContext context) => ScreenWrapper(
      backgroundColor: const Color(0xFFF6F4F6),
      child: BlocListener<ProfileBloc, ProfileState>(
        listener: (context, state) {
          if(state.logoutStatus == LogoutStatus.success){
            context.go(AppRoutes.login);
          }else if(state.logoutStatus == LogoutStatus.failure){
            ToastUtils.showErrorToast(message: state.errorMessage);
          }
          if(state.deleteAccountStatus == DeleteAccountStatus.success){
            context.go(AppRoutes.login);
          }else if(state.deleteAccountStatus == DeleteAccountStatus.failure){
            ToastUtils.showErrorToast(message: state.errorMessage);
          }
        },
        child: BlocBuilder<ProfileBloc, ProfileState>(
          builder: (context, state) {
            switch (state.fetchStatus) {
              case ProfileFetchStatus.success:
                return SingleChildScrollView(
                  physics: const ClampingScrollPhysics(),
                  child: Column(
                    children: [
                      HeaderSection(userName: '${state.title} ${state.firstName} ${state.lastName}' ,profileImage: state.profileImageUrl ?? "", kycStatus: state.kycStatus ?? 0),
                      SizedBox(height: 16.h),
                      const ServicesGrid(),
                      //SizedBox(height: 16.h),
                      // MenuCard(
                      //   title: 'Become a Partner',
                      //   subtitle: 'Join FaydaMX & be a smart merchant',
                      //   color: const Color(0xFFC8FFE7),
                      //   imagePath: 'assets/images/become_partner.webp',
                      //   onTap: () {
                      //
                      //   },
                      // ),
                      // MenuCard(
                      //   title: 'Become a Service Provider',
                      //   subtitle: 'Apply for Skills & get business',
                      //   color: const Color(0xFFEFEFEF),
                      //   imagePath: 'assets/images/become_service.webp',
                      //   onTap: () {
                      //
                      //   },
                      // ),
                      SizedBox(height: 16.h),
                      /*const KycStatusWidget(),
                      SizedBox(height: 16.h),*/
                      const MenuList(),
                      SizedBox(height: 24.h),
                      (state.logoutStatus == LogoutStatus.loading) ?
                      const Center(child: CircularProgressIndicator(),) :
                      Padding(
                        padding: EdgeInsets.only(left: 16.w, right: 16.w),
                        child: RoundButton(text: "Logout", onPressed: () async {
                          context.read<ProfileBloc>().add(LogoutEvent());
                        },
                          isOutlined: true,
                        ),
                      ),
                      const SizedBox(height: 24),
                      SizedBox(height: 16.h),
                      const AppFooter(),
                    ],
                  ),
                );
              case ProfileFetchStatus.initial:
              default:
                return const Center(child: Text("Fetching profile..."));
            }
          },
        ),
      ),
    );
}
