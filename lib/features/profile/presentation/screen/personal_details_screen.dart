import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/navigation/app_routers.dart';
import '../../../../core/network/api_constants.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../domain/entities/user_profile.dart';
import '../bloc/profile/profile_bloc.dart';
import '../widgets/details_card.dart';

class PersonalDetailsScreen extends StatefulWidget {
  const PersonalDetailsScreen({super.key});

  @override
  State<PersonalDetailsScreen> createState() => _PersonalDetailsScreenState();
}

class _PersonalDetailsScreenState extends State<PersonalDetailsScreen> with RouteAware{
  String? type = "";
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_){
      final state = GoRouterState.of(context);
      if(state.extra != null){
        final data = state.extra as Map<String, dynamic>;
        type = data['type'];
      }
    });
    context.read<ProfileBloc>().add(FetchProfileData());
  }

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
  Future<void> didPopNext() async {
    context.read<ProfileBloc>().add(FetchProfileData());
    // if(type == "verification"){
    //   final readData  = sl<ReadSecureDataUseCase>();
    //   final name = await readData(key: SharedPreferenceKeys.userName);
    //   final pan = await readData(key: SharedPreferenceKeys.userPan);
    //   final email = await readData(key: SharedPreferenceKeys.userEmail);
    //   final dateOfBirth = await readData(key: SharedPreferenceKeys.userDateOfBirth);
    //   if(name == null || pan == null || email == null || dateOfBirth == null || name.isEmpty || pan.isEmpty || email.isEmpty || dateOfBirth.isEmpty){
    //     if(context.mounted){
    //       showDialog(
    //         context: context,
    //         builder: (BuildContext context) => const VerificationPopup(type: "kyc",walletExist: false,),
    //       );
    //     }
    //   }
    // }
  }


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
                Text('Personal Details',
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
            child: BlocBuilder<ProfileBloc, ProfileState>(
              builder: (context, state) {
                if (state.fetchStatus == ProfileFetchStatus.loading || state.fetchStatus == ProfileFetchStatus.initial) {
                  return const Center(child: CircularProgressIndicator());
                }
                if (state.fetchStatus == ProfileFetchStatus.success && state.user != null) {
                  return _buildProfileContent(context, state.user!);
                }
                if (state.fetchStatus == ProfileFetchStatus.failure) {
                  return const SizedBox.shrink();
                }
                return const SizedBox.shrink();
              },
            ),
          ),
        ],
      ),
    );

  Widget _buildProfileContent(BuildContext context, UserProfile userProfile) => Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const ClampingScrollPhysics(),
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                children: [
                  SizedBox(height: 24.h),
                  CircleAvatar(
                    radius: 40.r,
                    backgroundColor: AppTheme.primaryColor,
                    child: ClipOval(
                      child: Image.network(
                        "${ApiConstants.s3BucketPathWithoutSlash}${userProfile.profileImage ?? ""}",
                        fit: BoxFit.cover,
                        width: 90.r,
                        height: 90.r,
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          return const Center(
                            child: CircularProgressIndicator(
                              strokeWidth: 2,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) => Icon(
                            Icons.person,
                            size: 50.r,
                            color: Colors.white,
                          ),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),
                  DetailsCard(userProfile: userProfile),
                  SizedBox(height: 32.h),
                  SizedBox(
                    width: double.infinity,
                    height: 50.h,
                    child: OutlinedButton(
                      onPressed: () => context.push(AppRoutes.editPersonalDetails, extra: {
                        'userProfile': userProfile,
                      }),
                      style: OutlinedButton.styleFrom(
                        disabledForegroundColor: Colors.grey.withValues(alpha: 0.38),
                        side: BorderSide(
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                      child: Text(
                        'Edit Details',
                        style: TextStyle(
                          fontSize: 16.sp,
                          fontWeight: FontWeight.bold,
                          color:Theme.of(context).primaryColor,
                        ),
                      ),
                    ),
                  ),
                  SizedBox(height: 32.h),

                ],
              ),
            ),
          ),
        ),
      ],
    );
}
