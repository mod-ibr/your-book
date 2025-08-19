import 'user_general_info.dart';

class GetGeneralInfoResponse {
  bool? success;
  int? statusCode;
  UserGeneralInfo? userGeneralInfo;
  String? message;
  dynamic errors;

  GetGeneralInfoResponse({
    this.success,
    this.statusCode,
    this.userGeneralInfo,
    this.message,
    this.errors,
  });

  factory GetGeneralInfoResponse.fromJson(Map<String, dynamic> json) {
    return GetGeneralInfoResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      userGeneralInfo: json['data'] == null
          ? null
          : UserGeneralInfo.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': userGeneralInfo?.toJson(),
        'message': message,
        'errors': errors,
      };
}
