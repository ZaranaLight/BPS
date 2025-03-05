import 'dart:convert';

ForgotPinModel forgotPinModelFromJson(String str) => ForgotPinModel.fromJson(json.decode(str));

String forgotPinModelToJson(ForgotPinModel data) => json.encode(data.toJson());

class ForgotPinModel {
  String? status;
  String? message;
  ForgotPinData? data;

  ForgotPinModel({
    this.status,
    this.message,
    this.data,
  });

  factory ForgotPinModel.fromJson(Map<String, dynamic> json) => ForgotPinModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : ForgotPinData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class ForgotPinData {
  String? email;
  String? firstName;
  String? lastName;
  bool? isEmailVerified;
  String? phoneNoCc;
  String? phoneNo;
  bool? isPhoneNoVerified;
  bool? isKycVerified;
  bool? isBiometricSetup;
  String? kycStatus;
  dynamic kycRejectReason;
  String? evmWalletAddress;
  String? solWalletAddress;
  String? bitCoinWalletAddress;
  bool? isActive;
  bool? isDeleted;
  String? token;

  ForgotPinData({
    this.email,
    this.firstName,
    this.lastName,
    this.isEmailVerified,
    this.phoneNoCc,
    this.phoneNo,
    this.isPhoneNoVerified,
    this.isKycVerified,
    this.isBiometricSetup,
    this.kycStatus,
    this.kycRejectReason,
    this.evmWalletAddress,
    this.solWalletAddress,
    this.bitCoinWalletAddress,
    this.isActive,
    this.isDeleted,
    this.token,
  });

  factory ForgotPinData.fromJson(Map<String, dynamic> json) => ForgotPinData(
    email: json["email"],
    firstName: json["firstName"],
    lastName: json["lastName"],
    isEmailVerified: json["isEmailVerified"],
    phoneNoCc: json["phoneNoCC"],
    phoneNo: json["phoneNo"],
    isPhoneNoVerified: json["isPhoneNoVerified"],
    isKycVerified: json["isKycVerified"],
    isBiometricSetup: json["isBiometricSetup"],
    kycStatus: json["kycStatus"],
    kycRejectReason: json["kycRejectReason"],
    evmWalletAddress: json["EVMWalletAddress"],
    solWalletAddress: json["SolWalletAddress"],
    bitCoinWalletAddress: json["BitCoinWalletAddress"],
    isActive: json["isActive"],
    isDeleted: json["isDeleted"],
    token: json["token"],
  );

  Map<String, dynamic> toJson() => {
    "email": email,
    "firstName": firstName,
    "lastName": lastName,
    "isEmailVerified": isEmailVerified,
    "phoneNoCC": phoneNoCc,
    "phoneNo": phoneNo,
    "isPhoneNoVerified": isPhoneNoVerified,
    "isKycVerified": isKycVerified,
    "isBiometricSetup": isBiometricSetup,
    "kycStatus": kycStatus,
    "kycRejectReason": kycRejectReason,
    "EVMWalletAddress": evmWalletAddress,
    "SolWalletAddress": solWalletAddress,
    "BitCoinWalletAddress": bitCoinWalletAddress,
    "isActive": isActive,
    "isDeleted": isDeleted,
    "token": token,
  };
}
