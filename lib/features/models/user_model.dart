/*
{
    "email":"email@gmail.com",
    "firstName":"abwefc",
    "lastName":"afwbc",
    "mobile":"017777777777",
    "password":"123456"
}
*/

class UserModel {
  final String email;
  final String firstName;
  final String lastName;
  final String mobile;
  final String? password;

  UserModel({
    required this.email,
    required this.firstName,
    required this.lastName,
    required this.mobile,
    this.password,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    return UserModel(
      email: json['email'] ?? '',
      firstName: json['firstName'] ?? '',
      lastName: json['lastName'] ?? '',
      mobile: json['mobile'] ?? '',
      password: json['password'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      "email": email,
      "firstName": firstName,
      "lastName": lastName,
      "mobile": mobile,
      "password": password,
    };
  }
}
