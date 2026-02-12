import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/di/service_locator.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/utils/asset_utils.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../../core/widgets/screen_wrapper.dart';
import '../../../home/presentation/widgets/footer_widget.dart';
import '../../../home/presentation/widgets/how_it_work_widget.dart';
import '../../../home/presentation/widgets/need_help_card.dart';
import '../../domain/entities/event_entity.dart';
import '../bloc/events/event_bloc.dart';
import '../cubit/tab_event_cubit.dart';
import '../widgets/event_list.dart';
import '../widgets/event_list_shimmer.dart';

class UpcomingEventScreen extends StatelessWidget {
  const UpcomingEventScreen({super.key});

  @override
  Widget build(BuildContext context) => MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => sl<EventBloc>()),
        BlocProvider(create: (_) => sl<TabEventCubit>()),
  ],
  child: const UpcomingEventView(),
);
}

class UpcomingEventView extends StatefulWidget {
  const UpcomingEventView({super.key});

  @override
  State<UpcomingEventView> createState() => _UpcomingEventViewState();
}

class _UpcomingEventViewState extends State<UpcomingEventView> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    context.read<TabEventCubit>().changeTab(0);
    context.read<EventBloc>().add(PastEventsInitialFetched());
    _scrollController.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController.removeListener(_onScroll);
    _scrollController.dispose();
    super.dispose();
  }


  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9);
  }

  void _onScroll() {
    if (_isBottom) {
        final state = context.read<TabEventCubit>().state;
        if (state is TabEventInitial) {
          switch (state.tabIndex) {
            case 0:
              context.read<EventBloc>().add(PastMoreEventsFetched());
              break;
            case 1:
              context.read<EventBloc>().add(UpcomingMoreEventsFetched());
              break;
          }
        }
      }
    }

  @override
  Widget build(BuildContext context) => ScreenWrapper(
      backgroundColor: AppTheme.backgroundColor,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.only(top: 10.h, left: 16.w, right: 16.w, bottom: 10.h),
            child: Row(
              children: [
                IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back)),
                Text(
                  'Events',
                  style: Theme.of(context).textTheme.labelSmall?.copyWith(
                    color: AppTheme.textBlack,
                    fontWeight: FontWeight.w500,
                    fontSize: 13.sp,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.only(top: 16.h,bottom: 16.h),
            child: _selectTabWidget(0, context),
          ),
          Padding(
            padding: EdgeInsets.only(bottom: 10.h,left: 16.w,right: 16.w),
            child: InkWell(onTap:(){
              context.push(AppRoutes.couponHistory, extra: true,);
            },child: _buildClaimGiftBanner(context)),
          ),
          Expanded(
              child: SingleChildScrollView(
                  controller: _scrollController,
                  child: _buildContentArea(context)
              )
          ),
          SizedBox(height: 10.h),
        ],
      ),
    );

  Widget _buildContentArea(BuildContext context) => BlocBuilder<TabEventCubit,TabEventState>(
      builder: (context, state) {
        if (state is TabEventInitial) {
          switch (state.tabIndex) {
            case 0:
              return Column(
                children: [
                  _listPastEvents(context),
                  SizedBox(height: 16.h),
                  const HowItWorksWidget(),
                  const NeedHelpCard(),
                  SizedBox(height: 16.h),
                  const AppFooter(),
                ],
              );
            case 1:
              return Column(
                children: [
                  _listUpcomingEvents(context),
                  SizedBox(height: 16.h),
                  const HowItWorksWidget(),
                  const NeedHelpCard(),
                  SizedBox(height: 16.h),
                  const AppFooter(),
                ],
              );
            default:
              return const SizedBox.shrink();
          }
        }
        return const SizedBox.shrink();
      }
    );

  Widget _listPastEvents(BuildContext context) => BlocBuilder<EventBloc, EventState>(
      builder: (context, state) {
        if (state is EventLoading) {
          return Center(child: _buildShimmerEffect());
        } else if (state is EventPastLoaded) {
          if(state.pastEvents.isNotEmpty){
            final groupedEvents = _groupEventsByDate(state.pastEvents,false);
            final groupKeys = groupedEvents.keys.toList();
            return Padding(
              padding: EdgeInsets.only(left: 16.w, right: 16.w,),
              child: ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: groupedEvents.length,
                physics: const NeverScrollableScrollPhysics(),
                itemBuilder: (context, groupIndex) {
                  final groupTitle = groupKeys[groupIndex];
                  final eventsInGroup = groupedEvents[groupTitle]!;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                        child: Text(
                          groupTitle,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                            color: AppTheme.color000D25,
                          ),
                        ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: eventsInGroup.length,
                        itemBuilder: (context, eventIndex) {
                          final event = eventsInGroup[eventIndex];
                          return EventList(event: event,);
                        },
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 10.w),
              ),
            );
          }else{
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppAssets.empty,
                    height: 100.h,
                    width: 100.w,
                  ),
                  SizedBox(height: 16.h),
                  // Text('No Past Events Exist',
                  Text('No Results Exists',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            );
          }
        } else if (state is EventFailure) {
          ToastUtils.showErrorToast(message: state.message);
          return const SizedBox.shrink();
        }
        return const SizedBox.shrink();
      },
    );

  Widget _listUpcomingEvents(BuildContext context) => BlocBuilder<EventBloc, EventState>(
      builder: (context, state) {
        if (state is EventLoading) {
          return Center(child: _buildShimmerEffect());
        } else if (state is EventUpComingLoaded) {
          if(state.upcomingEvents.isNotEmpty){
            final groupedEvents = _groupEventsByDate(state.upcomingEvents,true);
            final groupKeys = groupedEvents.keys.toList();
            return Padding(
              padding: EdgeInsets.only(left: 16.w, right: 16.w,),
              child: ListView.separated(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: groupedEvents.length,
                itemBuilder: (context, groupIndex) {
                  final groupTitle = groupKeys[groupIndex];
                  final eventsInGroup = groupedEvents[groupTitle]!;
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                        child: Text(
                          groupTitle,
                          style: Theme.of(context).textTheme.labelLarge?.copyWith(
                            fontWeight: FontWeight.w500,
                            fontSize: 12.sp,
                            color: AppTheme.color000D25,
                          ),
                        ),
                      ),
                      ListView.builder(
                        shrinkWrap: true,
                        physics: const NeverScrollableScrollPhysics(),
                        padding: EdgeInsets.zero,
                        itemCount: eventsInGroup.length,
                        itemBuilder: (context, eventIndex) {
                          final event = eventsInGroup[eventIndex];
                          return EventList(event: event);
                        },
                      ),
                    ],
                  );
                },
                separatorBuilder: (context, index) => SizedBox(height: 10.w),
              ),
            );
          }else{
            return Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    AppAssets.empty,
                    height: 100.h,
                    width: 100.w,
                  ),
                  SizedBox(height: 16.h),
                  // Text('No Upcoming Events Exist',
                  Text('No upcoming events exist',
                    style: Theme.of(context).textTheme.labelSmall?.copyWith(
                      color: AppTheme.textBlack,
                      fontWeight: FontWeight.w500,
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
            );
          }
        } else if (state is EventFailure) {
          ToastUtils.showErrorToast(message: state.message);
          return const SizedBox.shrink();
        }
        return const SizedBox.shrink();
      },
    );


  Widget _buildShimmerEffect() => Padding(
      padding: EdgeInsets.only(left: 16.w, right: 16.w,),
      child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: AppShimmerView(
              child: Text(
                "Upcoming Events",
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp,
                  color: AppTheme.color000D25,
                ),
              ),
            ),
          ),
          ListView.builder(
            shrinkWrap: true,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: 10,
            itemBuilder: (context, eventIndex) => const EventListShimmer(),
          ),
        ],
      ),
    );

  Widget _selectTabWidget(int tabIndex, BuildContext context) {
    final tabTitles = <String>["Results", "Upcoming"];
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 4.h),
      width: double.infinity,
      child: BlocBuilder<TabEventCubit, TabEventState>(
        builder: (context, state) {
          final selectedIndex = (state is TabEventInitial)
              ? state.tabIndex
              : 0;
          return Row(
            children: List.generate(tabTitles.length, (index) {
              final isSelected = selectedIndex == index;
              return Expanded(
                child: InkWell(
                  onTap: () {
                    WidgetsBinding.instance.addPostFrameCallback((_) {
                      if (_scrollController.hasClients) {
                        _scrollController.jumpTo(0);
                      }
                    });
                    context.read<TabEventCubit>().changeTab(index);
                    switch (index) {
                      case 0:
                        context.read<EventBloc>().add(PastEventsInitialFetched());
                        break;
                      case 1:
                        context.read<EventBloc>().add(UpcomingEventsInitialFetched());
                        break;
                    }
                  },
                  child: Column(
                    children: [
                      Padding(
                        padding: EdgeInsets.symmetric(vertical: 4.h),
                        child: Text(
                          tabTitles[index],
                          style: Theme
                              .of(context)
                              .textTheme
                              .labelMedium
                              ?.copyWith(
                            color: isSelected ? AppTheme.primaryColor : AppTheme
                                .textPrimaryColor,
                            fontSize: 11.sp,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                      SizedBox(height: 8.h),
                      Container(
                        height: 3.h,
                        margin: EdgeInsets.symmetric(horizontal: 16.w),
                        decoration: BoxDecoration(
                          color: isSelected ? AppTheme.primaryColor : Colors
                              .transparent,
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      Container(height: 1.h,
                          width: double.infinity,
                          color: AppTheme.greyText),
                    ],
                  ),
                ),
              );
            }),
          );
        },
      ),
    );
  }

  Widget _buildClaimGiftBanner(BuildContext context) => Container(
      width: double.infinity,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppTheme.colorF7858A,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Row(
        children: [
          SizedBox(width: 6.w),
          Image.asset(AppAssets.giftBoxEvent, width: 50.w, height: 50.h),
          SizedBox(width: 6.w),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                'Claim Gift',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w600,
                  fontSize: 16.sp,
                ),
              ),
              Text(
                'Check My Winning Coupons',
                style: Theme.of(context).textTheme.labelMedium?.copyWith(
                  color: Colors.white,
                  fontWeight: FontWeight.w500,
                  fontSize: 12.sp,
                ),
              ),
            ],
          ),
        ],
      ),
    );

  Map<String, List<EventEntity>> _groupEventsByDate(List<EventEntity> events,bool sortAscending) {
    final sortedEvents = List<EventEntity>.from(events)
      ..sort((a, b) => sortAscending
          ? a.eventDate.compareTo(b.eventDate)
          : b.eventDate.compareTo(a.eventDate));

    final grouped = <String, List<EventEntity>>{};
    for (var event in sortedEvents) {
      final label = _getDateLabel(event.eventDate,sortAscending);
      grouped.putIfAbsent(label, () => []).add(event);
    }
    return grouped;
  }

  String _getDateLabel(DateTime eventDate,bool isUpcomingTab) {
    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final eventDay = DateTime(eventDate.year, eventDate.month, eventDate.day);

    // if (eventDay == today) return 'Today';
    //
    // if (isUpcomingTab) {
    //   final tomorrow = today.add(const Duration(days: 1));
    //   if (eventDay == tomorrow) return 'Tomorrow';
    // } else {
    //   final yesterday = today.subtract(const Duration(days: 1));
    //   if (eventDay == yesterday) return 'Yesterday';
    // }

    return DateFormat('MMMM dd, yyyy').format(eventDate);
  }
}