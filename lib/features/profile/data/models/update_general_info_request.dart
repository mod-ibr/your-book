import 'dart:io';
import 'package:yourbook/features/profile/presentation/manager/profile_cubit/profile_cubit.dart';

class UpdateGeneralInfoRequest {
  final File? profileImage;
  final String? name,
      countryCode,
      countryDialCode,
      dialCode,
      phone,
      gender,
      birthDate;
  final AccountFormType accountFormType;

  UpdateGeneralInfoRequest(
      {this.profileImage,
      this.name,
      this.countryCode,
      this.countryDialCode,
      this.dialCode,
      this.phone,
      this.gender,
      this.birthDate,
      required this.accountFormType});

  factory UpdateGeneralInfoRequest.fromJson(Map<String, dynamic> json) =>
      UpdateGeneralInfoRequest(
        profileImage: json['photo'],
        name: json['name'] as String,
        countryCode: json['country_id'] as String,
        countryDialCode: json['user_country_dial_code'] as String,
        dialCode: json['dial_code'] as String,
        phone: json['phone'] as String,
        gender: json['gender'] as String,
        birthDate: json['birth_date'] as String,
        accountFormType: (AccountFormType.values[AccountFormType.values
            .indexWhere((element) => json['form_type'] is String
                ? (element.name == json['form_type'].toString().toLowerCase())
                : (element.index + 1 == json['form_type']))]),
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'country_id': countryCode,
        'dial_code': dialCode,
        'user_country_dial_code': countryDialCode,
        'phone': phone,
        'gender': gender,
        'birth_date': birthDate,
        'form_type': accountFormType.name,
      };
}
