import 'errors.dart';

class UpdateGeneralInfoResponse {
  bool? success;
  int? statusCode;
  dynamic data;
  String? message;
  Errors? errors;

  UpdateGeneralInfoResponse({
    this.success,
    this.statusCode,
    this.data,
    this.message,
    this.errors,
  });

  factory UpdateGeneralInfoResponse.fromJson(Map<String, dynamic> json) {
    return UpdateGeneralInfoResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      data: json['data'] as dynamic,
      message: json['message'] as String?,
      errors: json['errors'] == null
          ? null
          : Errors.fromJson(json['errors'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': data,
        'message': message,
        'errors': errors?.toJson(),
      };
}
