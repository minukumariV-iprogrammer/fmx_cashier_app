import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../../core/di/service_locator.dart';
import '../../../../../core/theme/app_theme.dart';
import '../../../../core/constants/constant.dart';
import '../../../../core/navigation/app_routers.dart';
import '../../../../core/widgets/app_shimmer.dart';
import '../../../upcoming_event/domain/entities/event_entity.dart';
import '../../../upcoming_event/presentation/widgets/event_list.dart';
import '../../../upcoming_event/presentation/widgets/event_list_shimmer.dart';
import '../cubit/events/events_cubit.dart';

class UpcomingEventView extends StatelessWidget {
  const UpcomingEventView({super.key});

  @override
  Widget build(BuildContext context) => BlocProvider<EventsCubit>(
      create: (_) => sl<EventsCubit>(),
      child: const UpcomingEventSection(),
    );
}

class UpcomingEventSection extends StatelessWidget {
  const UpcomingEventSection({super.key});

  @override
  Widget build(BuildContext context) => ValueListenableBuilder<int>(
      valueListenable: sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier),
      builder: (context, value, child) {
        // Call getEvents() when notifier changes to refresh events from API
        // This ensures we get the updated isPlayed flag from the API after spin is played
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (context.mounted) {
            context.read<EventsCubit>().getEvents();
          }
        });
        return BlocBuilder<EventsCubit, EventsState>(
          builder: (context, state) {
        if(state is EventsLoadingState){
          return _buildShimmerEffect(context);
        }else if(state is EventsSuccessState){
          if(state.upComingEvents.isEmpty){
            return const SizedBox.shrink();
          }else{
            final groupedEvents = UpcomingEventSection._groupEventsByDate(state.upComingEvents,true);
            final allEvents = groupedEvents.values.expand((e) => e).toList();

            return Column(
              children: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                  child: InkWell(
                    onTap: () {
                      context.push(AppRoutes.upcomingEvents);
                    },
                    borderRadius: BorderRadius.circular(8),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Text(
                          // 'UPCOMING EVENT (${ state.upComingEvents.isNotEmpty ? state.upComingEvents[0].total : 0})',
                          'Upcoming Lucky Draws (${ state.upComingEvents.isNotEmpty ? state.upComingEvents[0].total : 0})',
                          style: Theme.of(context).textTheme.labelMedium?.copyWith(
                            color: AppTheme.textPrimaryColor,
                            fontSize: 12.sp,
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        Padding(
                            padding: const EdgeInsets.all(4.0),
                            child:
                            Image.asset('assets/images/right_arrow.webp', height: 18.h),
                          ),

                      ],
                    ),
                  ),
                ),
                SizedBox(
                  height: Platform.isIOS ? 440.h : 435.h,
                  child: SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: allEvents.asMap().entries.map((entry) {
                        final index = entry.key;
                        final event = entry.value;
                        return Padding(
                          padding: EdgeInsets.only(right: index < allEvents.length - 1 ? 12.w : 0),
                          child: EventList(event: event),
                        );
                      }).toList(),
                    ),
                  ),
                ),
              ],
            );
          }
        }else if (state is EventsErrorState){
          return const SizedBox.shrink();
        }
        return const SizedBox.shrink();
          },
        );
      },
    );

  static Map<String, List<EventEntity>> _groupEventsByDate(List<EventEntity> events,bool sortAscending) {
    final sortedEvents = List<EventEntity>.from(events)
      ..sort((a, b) => sortAscending
          ? a.eventDate.compareTo(b.eventDate)
          : b.eventDate.compareTo(a.eventDate));

    final grouped = <String, List<EventEntity>>{};
    for (var event in sortedEvents) {
      final label = UpcomingEventSection._getDateLabel(event.eventDate,sortAscending);
      grouped.putIfAbsent(label, () => []).add(event);
    }
    return grouped;
  }

  static String _getDateLabel(DateTime eventDate,bool isUpcomingTab) {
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


Widget _buildShimmerEffect(BuildContext context) => Padding(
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
        SizedBox(
          height: Platform.isIOS ? 336.h : 340.h,
          child: ListView.separated(
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.zero,
            itemCount: 4,
            separatorBuilder: (_, e) => SizedBox(width: 12.w),
            itemBuilder: (context, eventIndex) => const EventListShimmer(),
          ),
        ),
      ],
    ),
  );