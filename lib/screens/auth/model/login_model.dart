class LoginData {
  String? token;
  String? email;
  String? phoneNo;
  String? phoneNoCc;
  bool? isEmailVerified;
  bool? isPhoneNoVerified;
  String? kycStatus;
  bool? isKycVerified;

  LoginData({
    this.token,
    this.email,
    this.phoneNo,
    this.phoneNoCc,
    this.isEmailVerified,
    this.isPhoneNoVerified,
    this.kycStatus,
    this.isKycVerified,
  });

  factory LoginData.fromJson(Map<String, dynamic> json) => LoginData(
        token: json["token"],
        email: json["email"],
        phoneNo: json["phoneNo"],
        phoneNoCc: json["phoneNoCC"],
        isEmailVerified: json["isEmailVerified"],
        isPhoneNoVerified: json["isPhoneNoVerified"],
        kycStatus: json["kycStatus"],
        isKycVerified: json["isKycVerified"],
      );

  Map<String, dynamic> toJson() => {
        "token": token,
        "email": email,
        "phoneNo": phoneNo,
        "phoneNoCC": phoneNoCc,
        "isEmailVerified": isEmailVerified,
        "isPhoneNoVerified": isPhoneNoVerified,
        "kycStatus": kycStatus,
        "isKycVerified": isKycVerified,
      };
}
