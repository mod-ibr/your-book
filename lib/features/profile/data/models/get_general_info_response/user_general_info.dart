import 'interest.dart';

class UserGeneralInfo {
  int? userId;
  int? accountUpdated;
  String? name;
  String? countryId;
  String? phone;
  String? birthDate;
  int? gender;
  String? avatar;
  String? countryName;
  String? dialCode;
  DateTime? mobileVerifiedAt;
  DateTime? emailVerifiedAt;

  List<Interest>? interests;
  int? followersCount;
  int? followingsCount;
  int? postsCount;

  UserGeneralInfo({
    this.userId,
    this.accountUpdated,
    this.name,
    this.countryId,
    this.phone,
    this.birthDate,
    this.gender,
    this.avatar,
    this.countryName,
    this.dialCode,
    this.mobileVerifiedAt,
    this.emailVerifiedAt,
    this.interests,
    this.followersCount,
    this.followingsCount,
    this.postsCount,
  });

  factory UserGeneralInfo.fromJson(Map<String, dynamic> json) =>
      UserGeneralInfo(
        userId: json['user_id'] as int?,
        accountUpdated: json['account_updated'] as int?,
        name: json['name'] as String?,
        countryId: json['country_id'] as String?,
        phone: json['phone'] as String?,
        birthDate: json['birth_date'] as String?,
        gender: json['gender'] as int?,
        avatar: json['avatar'] as String?,
        countryName: json['country_name'] as String?,
        dialCode: json['dial_code'] as String?,
        mobileVerifiedAt: json['mobile_verified_at'] == null
            ? null
            : DateTime.parse(json['mobile_verified_at'] as String),
        emailVerifiedAt: json['email_verified_at'] == null
            ? null
            : DateTime.parse(json['email_verified_at'] as String),
        interests: (json['interests'] as List<dynamic>?)
            ?.map((e) => Interest.fromJson(e as Map<String, dynamic>))
            .toList(),
        followersCount: json['followers_count'] as int?,
        followingsCount: json['followings_count'] as int?,
        postsCount: json['posts_count'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'account_updated': accountUpdated,
        'name': name,
        'country_id': countryId,
        'phone': phone,
        'birth_date': birthDate,
        'gender': gender,
        'avatar': avatar,
        'country_name': countryName,
        'dial_code': dialCode,
        'mobile_verified_at': mobileVerifiedAt?.toIso8601String(),
        'email_verified_at': emailVerifiedAt?.toIso8601String(),
        'interests': interests?.map((e) => e.toJson()).toList(),
        'followers_count': followersCount,
        'followings_count': followingsCount,
        'posts_count': postsCount,
      };
}
