import '../../../../core/constants/constant.dart';
import '../../../../core/network/api_service.dart';
import '../../../../core/network/errors/exceptions.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../../../core/utils/date_utils.dart';
import '../../domain/entities/created_job.dart';
import '../../domain/entities/job_ad.dart';
import '../model/classified_ad_create_request_model.dart';
import '../model/classified_ad_details_response_model.dart' as classified_ad_details_response_model;
import '../model/classified_ad_get_all_request_model.dart';
import '../model/classified_ad_request_model.dart';

abstract class ClassifiedAdsRemoteDataSource {
  Future<List<JobAd>> getClassifiedAds(String userId,String forWho,num pageNumber,String? searchValue);
  Future<JobAd> getJobAdDetails(String jobId);
  Future<CreatedJobAd> createAd(ClassifiedAdRequestModel ad,num stateId);
}

class ClassifiedAdsRemoteDataSourceImpl implements ClassifiedAdsRemoteDataSource {
  final ApiService apiService;

  ClassifiedAdsRemoteDataSourceImpl({required this.apiService});

  @override
  Future<CreatedJobAd> createAd(ClassifiedAdRequestModel ad,num stateId ) async {

    final request = ClassifiedAdCreateRequestModel(
      icon: ad.adIcon,
      jobTitle: ad.title,
      companyOrShopName: ad.company,
      experience: ad.experience,
      position: ad.jobType,
      salaryPerMonth: ad.monthlyIncome,
      aboutRole: ad.about,
      stateId: stateId,
      zipCode: ad.zipCode,
      cityName: ad.city,
      address: ad.address,
      phone: ad.mobileNumber,
      alternatePhone: ad.alternateMobile,
      whatsAppNo: ad.whatsappNumber,
      email: ad.email,
      adsStartDate: ad.startDate.toString(),
      adsEndDate: ad.endDate.toString(),
    );
    final responseModel = await handleApiCall(apiService.createClassifiedJobs(request));
    if(responseModel.success ?? false){
      return CreatedJobAd(uniqueId: responseModel.data?.uniqueId ?? "", status: "Success");
    }else{
      throw ServerException(message: responseModel.message ?? "Something Went Wrong!");
    }
  }

  @override
  Future<List<JobAd>> getClassifiedAds(String userId,String forWho,num pageNumber,String? searchValue) async {
    final request = ClassifiedAdGetAllRequestModel(
      customerId: forWho == Constant.mySelfAds ? userId : null,
      limit: 10,
      page: pageNumber.toInt(),
      status: forWho == Constant.mySelfAds ? ["In Draft", "Active", "Inactive", "Pending", "Declined", "Expired"] : ["Active"],
      search: (searchValue ?? "").isEmpty ? null : searchValue,
    );

    final responseModel = await handleApiCall(apiService.getClassifiedJobList(request));
    if(responseModel.success ?? false){
      final jobAds = <JobAd>[];
      for(var result in responseModel.data?.result ?? []){
        final jobAd = JobAd(
          jobId: result.id ?? "",
          uniqueId: result.uniqueId ?? "",
          status: result.status ?? "",
          title: result.jobTitle ?? "",
          companyName: result.companyOrShopName ?? "",
          companyLogoUrl: result.icon ?? "",
          location: "${result.address ?? ""}, ${result.cityName ?? ""}",
          experience: result.experience.toString(),
          employmentType: result.position ?? "",
          salary: double.tryParse(result.salaryPerMonth ?? "0"),
          description: result.aboutRole ?? "",
          postedDate: LocalDateUtils.convertUtcToLocal(DateTime.parse(result.adsStartDate ?? DateTime.now().toString())),
          validTillDate: LocalDateUtils.convertUtcToLocal(DateTime.parse(result.adsEndDate ?? DateTime.now().toString())),
          email: result.email,
          phoneNumber: result.phone,
          whatsappNumber: result.whatsAppNo,
        );
        jobAds.add(jobAd);
      }
      return jobAds;
    }else {
      return [];
    }
  }

  @override
  Future<JobAd> getJobAdDetails(String jobId) async {
      final responseModel =  await handleApiCall(apiService.getClassifiedJobById(jobId));
      if(responseModel.success ?? false){
        final result = responseModel.data ?? classified_ad_details_response_model.Data();
        final jobAd = JobAd(
          jobId: result.id ?? "",
          uniqueId: result.uniqueId ?? "",
          status: result.status ?? "",
          title: result.jobTitle ?? "",
          companyName: result.companyOrShopName ?? "",
          companyLogoUrl: result.icon ?? "",
          location: "${result.address ?? ""}, ${result.cityName ?? ""}",
          experience: result.experience.toString(),
          employmentType: result.position ?? "",
          salary: double.tryParse(result.salaryPerMonth ?? "0"),
          description: result.aboutRole ?? "",
          postedDate: LocalDateUtils.convertUtcToLocal(DateTime.parse(result.adsStartDate ?? DateTime.now().toString())),
          validTillDate: LocalDateUtils.convertUtcToLocal(DateTime.parse(result.adsEndDate ?? DateTime.now().toString())),
          email: result.email,
          phoneNumber: result.phone,
          whatsappNumber: result.whatsAppNo,
        );
        return jobAd;
      }else{
        throw ServerException(message: responseModel.message ?? "Something Went Wrong!");
      }

  }
}
