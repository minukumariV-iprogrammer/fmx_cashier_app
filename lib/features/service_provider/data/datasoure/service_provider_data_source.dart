import '../../../../core/constants/constant.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/handle_api_call.dart';
import '../models/my_role_request_model.dart';
import '../models/service_providers_list_request_model.dart';
import '../models/sp_list_model.dart';
import '../models/success_response.dart';
import '../models/work_area_response_model.dart';

abstract class ServiceProviderDataSource {
  Future<ServiceProviderListData> serviceProviderList(String userId,String fromWho,num pageNumber,String categoryId,String? searchValue);
  Future<String> createServiceProvider(String id,MyRoleRequestModel request);
  Future<List<CitiesAddress>> workArea();
}

class ServiceProviderDataSourceImpl implements ServiceProviderDataSource {
  final ApiService _apiService;

  ServiceProviderDataSourceImpl(this._apiService);

  @override
  Future<ServiceProviderListData> serviceProviderList(String userId,String fromWho,num pageNumber,String categoryId,String? searchValue) async{
    final request = ServiceProvidersListRequestModel(
      limit: "10",
      page: pageNumber.toString(),
      customerId: fromWho == Constant.mySelfAds ? userId : null,
      serviceCategoryIds: categoryId != "" ? [categoryId] : null,
      search: (searchValue ?? "").isEmpty ? null : searchValue,
      status: fromWho == Constant.mySelfAds ? null : "Active",
    );
    final response = await handleApiCall(_apiService.getServiceProviderList(request));
    if(response.success == true){
     return response.data!;
    }
    return throw Exception('Something Went Wrong');

  }

  @override
  Future<String> createServiceProvider(String id,MyRoleRequestModel request) async{
    SuccessResponse apiResponse;
    if(id.isNotEmpty){
      final response = await handleApiCall(_apiService.updateServiceProvider(id,request));
      apiResponse = response;
    }else{
      final response = await handleApiCall(_apiService.createServiceProvider(request));
      apiResponse = response;
    }
    if(apiResponse.success == true){
      if(apiResponse.data != null && apiResponse.data['uniqueId'] != null){
        return apiResponse.data['uniqueId'];
      }
      return '';
    }
    return throw Exception('Something Went Wrong');
  }

  @override
  Future<List<CitiesAddress>> workArea() async{
    final response = await handleApiCall(_apiService.getWorkArea());
    return response.data ?? [];
  }
}