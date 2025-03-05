import 'dart:convert';

LoginWithPinModel loginWithPinModelFromJson(String str) => LoginWithPinModel.fromJson(json.decode(str));

String loginWithPinModelToJson(LoginWithPinModel data) => json.encode(data.toJson());

class LoginWithPinModel {
  String? status;
  String? message;
  LoginWithPinData? data;

  LoginWithPinModel({
    this.status,
    this.message,
    this.data,
  });

  factory LoginWithPinModel.fromJson(Map<String, dynamic> json) => LoginWithPinModel(
    status: json["status"],
    message: json["message"],
    data: json["data"] == null ? null : LoginWithPinData.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "status": status,
    "message": message,
    "data": data?.toJson(),
  };
}

class LoginWithPinData {
  String? email;
  dynamic firstName;
  dynamic lastName;
  bool? isEmailVerified;
  String? phoneNoCc;
  String? phoneNo;
  bool? isPhoneNoVerified;
  bool? isKycVerified;
  bool? isBiometricSetup;
  String? kycStatus;
  dynamic kycRejectReason;
  dynamic evmWalletAddress;
  dynamic solWalletAddress;
  dynamic bitCoinWalletAddress;
  bool? isActive;
  bool? isDeleted;
  String? token;

  LoginWithPinData({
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

  factory LoginWithPinData.fromJson(Map<String, dynamic> json) => LoginWithPinData(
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
