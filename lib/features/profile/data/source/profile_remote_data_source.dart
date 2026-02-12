import '../../../../core/constants/shared_preference_keys.dart';
import '../../../../core/di/service_locator.dart';
import '../../../../core/extension/date_extensions.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../../../core/usecase/read_secure_data_usecase.dart';
import '../../../../core/usecase/save_secure_data_usecase.dart';
import '../../../../core/utils/ui_utils.dart';
import '../../../onboarding/data/models/logout_request_model.dart';
import '../../../onboarding/data/models/logout_response_model.dart';
import '../../domain/entities/city_entity.dart';
import '../../domain/entities/save_profile_entity.dart';
import '../../domain/entities/user_profile.dart';
import '../models/city_model.dart';
import '../models/city_response_model.dart' as city_response;
import '../models/profile_update_request_model.dart';

abstract class ProfileRemoteDataSource {
  Future<List<CityModel>> fetchCities();
  Future<String> saveCity(String userId, bool newUser,CityEntity saveCityModel);
  Future<SaveProfileEntity> saveUserProfile(String userId, UserProfile userProfile,String fromWhere);
  Future<LogoutResponseModel> logout(LogoutRequestModel requestModel);
  Future<UserProfile> getUserProfile(String userId);
  Future<void> deleteAccount(String userId);
}

class ProfileRemoteDataSourceImpl implements ProfileRemoteDataSource {
  final ApiService apiService;

  ProfileRemoteDataSourceImpl({required this.apiService});

  @override
  Future<List<CityModel>> fetchCities() async {
    final responseModel =  await handleApiCall(apiService.getCities());
    if(responseModel.success ?? false){
      final cities = <CityModel>[];
      for(city_response.Data city in responseModel.data ?? []){
        if(city.isActive == true){
          cities.add(CityModel(
              id: city.id ?? "",
              cityName: (city.cityName ?? "").capitalize(),
              stateId: city.stateId.toString(),
              stateName: (city.stateName ?? "").capitalize()));
        }
      }
      cities.sort((a, b) => a.cityName.compareTo(b.cityName));
      return cities;
    }else{
      throw ServerException(message: 'Failed to load cities from API');
    }
  }

  @override
  Future<String> saveCity(String userId, bool newUser,CityEntity saveCityModel) async {
    final saveData = sl<SaveSecureDataUseCase>();
    final readData = sl<ReadSecureDataUseCase>();
    
    final existingDefaultCityId = await readData(key: SharedPreferenceKeys.userDefaultCityId);
    final isOnboarding = newUser && (existingDefaultCityId == null || existingDefaultCityId.isEmpty);
    
    if (isOnboarding) {
      final request = ProfileUpdateRequestModel(
        cityId: saveCityModel.id,
        newUser: newUser,
      );
      final response = await handleApiCall(apiService.updateProfile(userId, request));
      if(response.success ?? false){
        await saveData(key: SharedPreferenceKeys.userDefaultCityId, value: saveCityModel.id);
        await saveData(key: SharedPreferenceKeys.userDefaultCityName, value: saveCityModel.cityName);
        await saveData(key: SharedPreferenceKeys.userDefaultStateName, value: saveCityModel.stateName);
        await saveData(key: SharedPreferenceKeys.userDefaultStateId, value: saveCityModel.stateId);
        
        await saveData(key: SharedPreferenceKeys.currentCityId, value: saveCityModel.id);
        await saveData(key: SharedPreferenceKeys.currentCityName, value: saveCityModel.cityName);
        await saveData(key: SharedPreferenceKeys.currentStateName, value: saveCityModel.stateName);
        await saveData(key: SharedPreferenceKeys.currentStateId, value: saveCityModel.stateId);
        
        await saveData(key: SharedPreferenceKeys.userCityId, value: saveCityModel.id);
        await saveData(key: SharedPreferenceKeys.userCityName, value: saveCityModel.cityName);
        await saveData(key: SharedPreferenceKeys.userStateName, value: saveCityModel.stateName);
        await saveData(key: SharedPreferenceKeys.userStateId, value: saveCityModel.stateId);
        return "Success";
      }else{
        return "Failed";
      }
    } else {
      await saveData(key: SharedPreferenceKeys.currentCityId, value: saveCityModel.id);
      await saveData(key: SharedPreferenceKeys.currentCityName, value: saveCityModel.cityName);
      await saveData(key: SharedPreferenceKeys.currentStateName, value: saveCityModel.stateName);
      await saveData(key: SharedPreferenceKeys.currentStateId, value: saveCityModel.stateId);
      
      await saveData(key: SharedPreferenceKeys.userCityId, value: saveCityModel.id);
      await saveData(key: SharedPreferenceKeys.userCityName, value: saveCityModel.cityName);
      await saveData(key: SharedPreferenceKeys.userStateName, value: saveCityModel.stateName);
      await saveData(key: SharedPreferenceKeys.userStateId, value: saveCityModel.stateId);
      return "Success";
    }
  }

  @override
  Future<SaveProfileEntity> saveUserProfile(String userId, UserProfile userProfile,String fromWhere) async {
    final request = ProfileUpdateRequestModel(
      firstName: userProfile.firstName,
      lastName: userProfile.lastName,
      title: userProfile.title,
      dateOfBirth: userProfile.dateOfBirth?.toIso8601(),
      gender: userProfile.gender.toLowerCase(),
      newUser: true,
    );
    if(fromWhere == "edit"){
      request.newUser = false;
      request.profilePicture = userProfile.profileImage;
      request.address = userProfile.addressLineOne;
      request.addressTwo  = userProfile.addressLineTwo;
      request.dateOfAnniversary = userProfile.dateOfAnniversary?.toIso8601();
      request.occupation = userProfile.occupation;
      request.email = userProfile.email;
      request.zipCode = userProfile.zipCode;
      request.pan = userProfile.panCard;
      }

    final response = await handleApiCall(apiService.updateProfile(userId, request));
    if(response.success ?? false){
      final saveData = sl.get<SaveSecureDataUseCase>();
      final userName  = '${request.title ?? ""} ${request.firstName ?? ""} ${request.lastName ?? ""}';
      await saveData(key: SharedPreferenceKeys.userName,value: userName);
      await saveData(key: SharedPreferenceKeys.userGender,value: request.gender ?? "");
      await saveData(key: SharedPreferenceKeys.userProfilePicture,value: request.profilePicture ?? "");
      await saveData(key: SharedPreferenceKeys.userPan,value: request.pan ?? "");
      await saveData(key: SharedPreferenceKeys.userDateOfBirth,value: request.dateOfBirth ?? "");
      await saveData(key: SharedPreferenceKeys.userEmail,value: request.email ?? "");

      return SaveProfileEntity(
          savedMessage: "Success",
          isWelcomeBonusGiven: response.data?.isWelcomeBonusGiven ?? false,
          welcomeBonusCoinsGiven: response.data?.welcomeBonusCoinsGiven ?? 0);
    }else{
      return SaveProfileEntity(savedMessage: response.message ?? "", isWelcomeBonusGiven: false, welcomeBonusCoinsGiven: 0);
    }
  }

  @override
  Future<LogoutResponseModel> logout(LogoutRequestModel requestModel) async => await handleApiCall(apiService.logout(requestModel));

  @override
  Future<UserProfile> getUserProfile(String userId) async {
    final response = await handleApiCall(apiService.getUserProfile(userId));
    if(response.success ?? false){
      final saveData = sl.get<SaveSecureDataUseCase>();
      final readData = sl.get<ReadSecureDataUseCase>();
      final userName  = '${response.data?.title ?? ""} ${response.data?.firstName ?? ""} ${response.data?.lastName ?? ""}';
      await saveData(key: SharedPreferenceKeys.userName,value: userName);
      await saveData(key: SharedPreferenceKeys.userProfilePicture,value: response.data?.profilePicture ?? "");
      await saveData(key: SharedPreferenceKeys.kycStatus,value: (response.data?.kycStatus ?? "0").toString());
      final mobile = await readData(key: SharedPreferenceKeys.userPhone) ?? "";
      
      String cityName = "";
      String stateName = "";
      final cityId = response.data?.cityId;
      
      if (cityId != null && cityId.isNotEmpty) {
        try {
          final cities = await fetchCities();
          final city = cities.firstWhere(
            (c) => c.id == cityId,
            orElse: () => CityModel(id: "", cityName: "", stateId: "", stateName: ""),
          );
          
          if (city.id.isNotEmpty) {
            cityName = city.cityName;
            stateName = city.stateName;
            
            await saveData(key: SharedPreferenceKeys.userDefaultCityId, value: city.id);
            await saveData(key: SharedPreferenceKeys.userDefaultCityName, value: city.cityName);
            await saveData(key: SharedPreferenceKeys.userDefaultStateName, value: city.stateName);
            await saveData(key: SharedPreferenceKeys.userDefaultStateId, value: city.stateId);
            
            final currentCityId = await readData(key: SharedPreferenceKeys.currentCityId);
            if (currentCityId == null || currentCityId.isEmpty) {
              await saveData(key: SharedPreferenceKeys.currentCityId, value: city.id);
              await saveData(key: SharedPreferenceKeys.currentCityName, value: city.cityName);
              await saveData(key: SharedPreferenceKeys.currentStateName, value: city.stateName);
              await saveData(key: SharedPreferenceKeys.currentStateId, value: city.stateId);
            }
          }
        } catch (e) {
          cityName = await readData(key: SharedPreferenceKeys.userDefaultCityName) ?? "";
          stateName = await readData(key: SharedPreferenceKeys.userDefaultStateName) ?? "";
        }
      } else {
        cityName = await readData(key: SharedPreferenceKeys.userDefaultCityName) ?? "";
        stateName = await readData(key: SharedPreferenceKeys.userDefaultStateName) ?? "";
      }

      return UserProfile(
        firstName: (response.data?.firstName ?? "").capitalize(),
        lastName: (response.data?.lastName ?? "").capitalize(),
        title: (response.data?.title ?? "").capitalize(),
        dateOfBirth: response.data?.dateOfBirth != null ? DateTime.parse(response.data?.dateOfBirth ?? "") : null,
        gender: (response.data?.gender ?? "").capitalize(),
        profileImage: response.data?.profilePicture ?? "",
        addressLineOne: response.data?.address,
        addressLineTwo: response.data?.addressTwo,
        occupation: response.data?.occupation,
        email: response.data?.email,
        zipCode: response.data?.zipCode,
        dateOfAnniversary: response.data?.dateOfAnniversary != null ? DateTime.parse(response.data?.dateOfAnniversary ?? "") : null,
        mobile: response.data?.phone ?? mobile,
        panCard: response.data?.pan,
        cityName: cityName,
        kycStatus: response.data?.kycStatus,
        state: stateName,
      );
    }else {
      return UserProfile(
        firstName: '',
        lastName: '',
        title: '',
        occupation: '',
        email: '',
        zipCode: '',
        dateOfBirth: DateTime.now(),
        gender: '',
        profileImage: '',
        addressLineOne: '',
        dateOfAnniversary: DateTime.now(),
        mobile: '',
        cityName: '',
      );
    }

  }

  @override
  Future<void> deleteAccount(String userId) async {
    await handleApiCall(apiService.deleteAccount(userId));
  }
}