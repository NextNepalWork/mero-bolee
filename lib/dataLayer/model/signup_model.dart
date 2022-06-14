import 'dart:convert';

class SignUpModel {
  String? email;
  String? password;
  String? address1;
  String? address2;
  String? address3;
  bool? agreeTermsAndCondition;
  String? city;
  String? confirmPassword;
  String? countryId;
  String? firstName;
  String? lastName;
  String? mobileNo;
  String? name;
  String? panNumber;
  String? phoneNo;
  String? provinceId;
  String? zip;
  SignUpModel({
    this.email,
    this.password,
    this.address1,
    this.address2,
    this.address3,
    this.agreeTermsAndCondition,
    this.city,
    this.confirmPassword,
    this.countryId,
    this.firstName,
    this.lastName,
    this.mobileNo,
    this.name,
    this.panNumber,
    this.phoneNo,
    this.provinceId,
    this.zip,
  });

  Map<String, dynamic> toMap() {
    return {
      'email': email,
      'password': password,
      'address1': address1,
      'address2': address2,
      'address3': address3,
      'agreeTermsAndCondition': agreeTermsAndCondition,
      'city': city,
      'confirmPassword': confirmPassword,
      'countryId': countryId,
      'firstName': firstName,
      'lastName': lastName,
      'mobileNo': mobileNo,
      'name': name,
      'panNumber': panNumber,
      'phoneNo': phoneNo,
      'provinceId': provinceId,
      'zip': zip,
    };
  }

  String toJson() => json.encode(toMap());
}
