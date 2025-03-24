import 'dart:convert';

LoginWithPinModel loginWithPinModelFromJson(String str) =>
    LoginWithPinModel.fromJson(json.decode(str));

String loginWithPinModelToJson(LoginWithPinModel data) =>
    json.encode(data.toJson());

class LoginWithPinModel {
  String? status;
  String? message;
  UserModel? data;

  LoginWithPinModel({
    this.status,
    this.message,
    this.data,
  });

  factory LoginWithPinModel.fromJson(Map<String, dynamic> json) =>
      LoginWithPinModel(
        status: json["status"],
        message: json["message"],
        data: json["data"] == null ? null : UserModel.fromJson(json["data"]),
      );

  Map<String, dynamic> toJson() => {
        "status": status,
        "message": message,
        "data": data?.toJson(),
      };
}

class UserModel {
  int? id;
  String? email;
  String? firstName;
  String? lastName;
  String? profileImage;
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
  String? role;
  String? token;

  UserModel({
    this.id,
    this.email,
    this.firstName,
    this.lastName,
    this.profileImage,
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
    this.role,
    this.token,
  });

  UserModel copyWith({
    int? id,
    String? email,
    String? firstName,
    String? lastName,
    String? profileImage,
    bool? isEmailVerified,
    String? phoneNoCc,
    String? phoneNo,
    bool? isPhoneNoVerified,
    bool? isKycVerified,
    bool? isBiometricSetup,
    String? kycStatus,
    dynamic kycRejectReason,
    dynamic evmWalletAddress,
    dynamic solWalletAddress,
    dynamic bitCoinWalletAddress,
    bool? isActive,
    bool? isDeleted,
    String? role,
    String? token,
  }) =>
      UserModel(
        id: id ?? this.id,
        email: email ?? this.email,
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        profileImage: profileImage ?? this.profileImage,
        isEmailVerified: isEmailVerified ?? this.isEmailVerified,
        phoneNoCc: phoneNoCc ?? this.phoneNoCc,
        phoneNo: phoneNo ?? this.phoneNo,
        isPhoneNoVerified: isPhoneNoVerified ?? this.isPhoneNoVerified,
        isKycVerified: isKycVerified ?? this.isKycVerified,
        isBiometricSetup: isBiometricSetup ?? this.isBiometricSetup,
        kycStatus: kycStatus ?? this.kycStatus,
        kycRejectReason: kycRejectReason ?? this.kycRejectReason,
        evmWalletAddress: evmWalletAddress ?? this.evmWalletAddress,
        solWalletAddress: solWalletAddress ?? this.solWalletAddress,
        bitCoinWalletAddress: bitCoinWalletAddress ?? this.bitCoinWalletAddress,
        isActive: isActive ?? this.isActive,
        isDeleted: isDeleted ?? this.isDeleted,
        role: role ?? this.role,
        token: token ?? this.token,
      );

  factory UserModel.fromJson(Map<String, dynamic> json) => UserModel(
        id: json["id"],
        email: json["email"],
        firstName: json["firstName"],
        lastName: json["lastName"],
        profileImage: json["profileImage"],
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
        role: json["role"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "id": id,
        "email": email,
        "firstName": firstName,
        "lastName": lastName,
        "profileImage": profileImage,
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
        "role": role,
        "token": token,
      };
}
