import 'dart:convert';

OtpVerificationModel otpVerificationModelFromJson(String str) => OtpVerificationModel.fromJson(json.decode(str));

String otpVerificationModelToJson(OtpVerificationModel data) => json.encode(data.toJson());

class OtpVerificationModel {
  String? status;
  String? message;
  OTPVerificationData? data;

  OtpVerificationModel({
    this.status,
    this.message,
    this.data,
  });

  factory OtpVerificationModel.fromJson(Map<String, dynamic> json) => OtpVerificationModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : OTPVerificationData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class OTPVerificationData {
  String? email;
  String? phoneNoCc;
  String? phoneNo;
  bool? isBiometricSetup;
  String? token;

  OTPVerificationData({
    this.email,
    this.phoneNoCc,
    this.phoneNo,
    this.isBiometricSetup,
    this.token,
  });

  factory OTPVerificationData.fromJson(Map<String, dynamic> json) => OTPVerificationData(
    email: json["email"],
    phoneNoCc: json["phoneNoCC"],
    phoneNo: json["phoneNo"],
    isBiometricSetup: json["isBiometricSetup"],
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "email": email,
    "phoneNoCC": phoneNoCc,
    "phoneNo": phoneNo,
    "isBiometricSetup": isBiometricSetup,
    "token": token,
  };
}
