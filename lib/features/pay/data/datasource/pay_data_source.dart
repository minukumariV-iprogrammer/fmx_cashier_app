import '../../../../core/network/api_service.dart';
import '../../../../core/network/handle_api_call.dart';
import '../../domain/entities/otp_entity.dart';
import '../../domain/entities/transfer_entity.dart';
import '../model/fund_transfer_request_model.dart';
import '../model/send_otp_wallet_request_model.dart';
import '../model/verify_otp_request_model.dart';

abstract class PayDataSource {
  Future<String> createWallet();
  Future<OtpEntity> sendOtp(String cardOtpAction);
  Future<String> verifyOtpWallet(String otpRequestId,String otp);
  Future<String> payMerchant(TransferEntity entity);
  Future<String> serverStatus();
}

class PayDataSourceImpl implements PayDataSource {
  final ApiService _apiService;
  PayDataSourceImpl(this._apiService);

  @override
  Future<String> createWallet() async {
   final response = await handleApiCall(_apiService.createWallet());
   if(response.success == true){
     return "Success";
   }else{
     return response.message ?? "Something went wrong";
   }
  }

  @override
  Future<OtpEntity> sendOtp(String cardOtpAction) async {
    final request = SendOtpWalletResquestModel(cardOtpAction: cardOtpAction);
    final response = await handleApiCall(_apiService.redeemSentOtpWallet(request));
    if(response.success == true){
      return OtpEntity(otpRequestId: response.data?.payload?.innerPayload?.otpRequestId ?? "", message: response.message ?? "");
    }else{
      return OtpEntity(otpRequestId: "", message: response.message ?? "");
    }
  }

  @override
  Future<String> verifyOtpWallet(String otpRequestId, String otp) async {
   final request = VerifyOtpWalletRequestModel(
       otpMedium: "MOBILE",
       otpRequestId: otpRequestId,
       otp: otp);
   final response = await handleApiCall(_apiService.verifyOtpWallet(request));
   if(response.success == true){
     return "Success";
   }else{
     return "Failed";
   }
  }

  @override
  Future<String> payMerchant(TransferEntity entity) async {
    final request = FundTransferRequestModel(
      merchantDetailId: entity.merchantDetailId,
      amount: entity.amount,
      otp: entity.otp,
      otpReferenceId: entity.otpReferenceId,
      productCode: entity.productCode,
      remarks: entity.remarks,
      otpMedium: entity.otpMedium,
    );
    final response = await handleApiCall(_apiService.fundTransferWallet(request));
    if(response.success == true){
      return "Success";
    }else{
      return "Failed";
    }
  }

  @override
  Future<String> serverStatus() async {
    final response = await handleApiCall(_apiService.serverStatus());
    if(response.success == true){
      return "Success";
    }else{
      return "Failed";
    }
  }
}