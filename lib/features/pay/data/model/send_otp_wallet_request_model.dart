/// cardOtpAction : "TRANSACTION_OTP"
/// ACTIVATE

class SendOtpWalletResquestModel {
  SendOtpWalletResquestModel({
      this.cardOtpAction,});

  SendOtpWalletResquestModel.fromJson(dynamic json) {
    cardOtpAction = json['cardOtpAction'];
  }
  String? cardOtpAction;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['cardOtpAction'] = cardOtpAction;
    return map;
  }

}