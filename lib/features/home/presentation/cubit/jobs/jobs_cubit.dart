import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../../core/constants/constant.dart';
import '../../../../classified_ads/domain/entities/job_ad.dart';
import '../../../../classified_ads/domain/usecase/list_classified_ad.dart';

part 'jobs_state.dart';

class JobsCubit extends Cubit<JobsState> {
  final ListCreateClassifiedAd getClassifiedJobs;
  JobsCubit({required this.getClassifiedJobs}) : super(JobsInitial());
  Future<void> getJobs() async {
    emit(JobsLoadingState());
    try {
      final result = await getClassifiedJobs(Constant.getAllAds,1,null);
      result.fold((failure) {
        emit(JobsErrorState());
      }, (success) {
        emit(JobsSuccessState(success));
      },);
    } catch (e) {
      emit(JobsErrorState());
    }
  }
}
