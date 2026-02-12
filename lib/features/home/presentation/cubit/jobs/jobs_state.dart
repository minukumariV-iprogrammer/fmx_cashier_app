part of 'jobs_cubit.dart';

@immutable
sealed class JobsState {}

final class JobsInitial extends JobsState {}

class JobsLoadingState extends JobsState {}

class JobsSuccessState extends JobsState {
  final List<JobAd> upComingJobs;

  JobsSuccessState(this.upComingJobs);
}

class JobsErrorState extends JobsState {}
