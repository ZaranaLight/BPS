class RegisterData {
  String? email;
  String? phoneNoCc;
  String? phoneNo;
  String? token;

  RegisterData({
    this.email,
    this.phoneNoCc,
    this.phoneNo,
    this.token,
  });

  factory RegisterData.fromJson(Map<String, dynamic> json) => RegisterData(
        email: json["email"],
        phoneNoCc: json["phoneNoCC"],
        phoneNo: json["phoneNo"],
        token: json["token"],
      );

  Map<String, dynamic> toJson() => {
        "email": email,
        "phoneNoCC": phoneNoCc,
        "phoneNo": phoneNo,
        "token": token,
      };
}
