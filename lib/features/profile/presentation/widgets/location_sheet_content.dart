import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/constant.dart';
import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/theme/app_theme.dart';
import '../../../../core/usecase/delete_secure_data_usecase.dart';
import '../../../../core/utils/toast_utils.dart';
import '../../../../core/widgets/custom_drop_down_text_field.dart';
import '../../../../core/widgets/round_button.dart';
import '../../domain/entities/city_entity.dart';
import '../bloc/location_selection/location_selection_bloc.dart';
import '../cubit/city_loader_cubit.dart';

class LocationSheetContent extends StatelessWidget {
  final Future<void> Function(CityEntity selectedCity) onSave;
  const LocationSheetContent({
    required this.onSave, super.key
  });

  @override
  Widget build(BuildContext context) {
    final keyboardInset = MediaQuery.of(context).viewPadding.bottom;
    final bottomPaddingValue = keyboardInset + 20.h;
    return BlocListener<LocationSelectionBloc, LocationSelectionState>(
      listener: (context, locState) async {
        if (locState is LocationSelectionSaveSuccess) {
          // Clear cached category lists when city changes to force fresh API call
          final deleteData = sl<DeleteSecureDataUseCase>();
          await deleteData(key: SharedPreferenceKeys.productCategoryList);
          await deleteData(key: SharedPreferenceKeys.serviceCategoryList);
          
          ToastUtils.showSuccessToast(message: 'City saved successfully.');
          onSave(locState.selectedCity ?? const CityEntity(id: "", cityName: "", stateId: "", stateName: ""));
          final notifier = sl<ValueNotifier<int>>(instanceName: Constant.cityChangeNotifier);
          notifier.value++;
          if (context.mounted) {
            context.pop();
          }
        } else if (locState is LocationSelectionSaveFailure) {
          ToastUtils.showErrorToast();
        }
      },
      child: Container(
        width: double.infinity,
        decoration: const BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.vertical(top: Radius.circular(20.0)),
        ),
        child: Padding(
          padding: EdgeInsets.only(
            top: 10.h, left: 20.w, right: 20.w,
            bottom: bottomPaddingValue,
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: <Widget>[
              Container(
                width: 114.w,
                height: 4.h,
                margin: EdgeInsets.symmetric(vertical: 8.h),
                decoration: BoxDecoration(
                  color: AppTheme.textBlack,
                  borderRadius: BorderRadius.circular(10.r),
                ),
              ),
              SizedBox(height: 10.h),
              Container(
                padding: EdgeInsets.all(12.r),
                decoration: const BoxDecoration(
                    color: AppTheme.backgroundColor,
                    shape: BoxShape.circle),
                child: Image.asset('assets/images/location_pin.webp',width: 50.r,height: 50.r,),
              ),
              SizedBox(height: 16.h),
              Text("Allow FaydaMX to access location", textAlign: TextAlign.center, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontSize: 16.sp,fontWeight: FontWeight.w700)),
              SizedBox(height: 8.h),
              Text("Set your location", textAlign: TextAlign.center, style: Theme.of(context).textTheme.bodyMedium?.copyWith(fontSize: 12.sp,fontWeight: FontWeight.w400)),
              SizedBox(height: 24.h),

              BlocConsumer<CityLoaderCubit, CityLoaderState>(
                listener: (context, cityState) {
                  if (cityState is CityLoaderSuccess) {
                    if (cityState.preselectedCity != null) {
                      context.read<LocationSelectionBloc>().add(
                        LocationCityManuallySelected(cityState.preselectedCity!),
                      );
                    } else {
                      context
                          .read<LocationSelectionBloc>()
                          .add(const LocationSelectionDataInitialized());
                    }
                  }
                },
                builder: (context, cityState) {
                  if (cityState is CityLoaderInitial || cityState is CityLoaderLoading) {
                    return Padding(
                      padding: EdgeInsets.symmetric(vertical: 40.h),
                      child: const Center(child: CircularProgressIndicator()),
                    );
                  } else if (cityState is CityLoaderError) {
                    return Padding(
                        padding: EdgeInsets.symmetric(vertical: 20.h),
                        child: Column(
                          children: [
                            Text('Something went wrong while fetching cities.', style: Theme.of(context).textTheme.labelSmall?.copyWith(color: Colors.red, fontSize: 12.sp)),
                            SizedBox(height: 10.h),
                            RoundButton(
                              text: "Retry",
                              onPressed: () => context.read<CityLoaderCubit>().fetchCities(),
                            )
                          ],
                        ));
                  } else if (cityState is CityLoaderSuccess) {
                    if (cityState.cities.isEmpty) {
                      return Padding(
                        padding: EdgeInsets.symmetric(vertical: 40.h),
                        child: const Center(child: Text('No cities found.')),
                      );
                    }
                    return BlocBuilder<LocationSelectionBloc, LocationSelectionState>(
                      builder: (context, locState) {
                        final cityNames = cityState.cities.map((c) => c.cityName).toList();
                        return SearchableSingleSelectInput(
                          items: cityNames,
                          labelText: 'City',
                          hintText: 'Select your city',
                          selectedValue: locState.selectedCity?.cityName,
                          onChanged: (selectedCityName) {
                            final selectedCity = cityState.cities.firstWhere(
                                  (city) => city.cityName == selectedCityName,
                            );
                            context.read<LocationSelectionBloc>().add(LocationCityManuallySelected(selectedCity));
                          },
                        );
                      },
                    );
                  }
                  return const SizedBox.shrink();
                },
              ),
              SizedBox(height: 32.h),
              BlocBuilder<LocationSelectionBloc, LocationSelectionState>(
                builder: (context, locState) {
                  final isSaving = locState is LocationSelectionSaving;
                  final canSave = locState.selectedCity != null && !isSaving;
                  return RoundButton(
                    text:  "Save & Continue",
                    onPressed: canSave ? () {
                      context.read<LocationSelectionBloc>().add(LocationSaveRequested(onSave));
                    } : null,
                    isLoading: isSaving,
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}