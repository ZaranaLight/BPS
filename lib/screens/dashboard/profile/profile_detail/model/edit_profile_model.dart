class EditProfileModel {
  String? firstName;
  String? lastName;
  String? profileImage;

  EditProfileModel({
    this.firstName,
    this.lastName,
    this.profileImage,
  });

  EditProfileModel copyWith({
    String? firstName,
    String? lastName,
    String? profileImage,
  }) =>
      EditProfileModel(
        firstName: firstName ?? this.firstName,
        lastName: lastName ?? this.lastName,
        profileImage: profileImage ?? this.profileImage,
      );

  factory EditProfileModel.fromJson(Map<String, dynamic> json) =>
      EditProfileModel(
        firstName: json["firstName"],
        lastName: json["lastName"],
        profileImage: json["profileImage"],
      );

  Map<String, dynamic> toJson() => {
        "firstName": firstName,
        "lastName": lastName,
        "profileImage": profileImage,
      };
}
