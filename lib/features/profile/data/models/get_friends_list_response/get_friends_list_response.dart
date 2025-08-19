import 'data.dart';

class GetFriendsListResponse {
  bool? success;
  int? statusCode;
  Data? data;
  String? message;
  dynamic errors;

  GetFriendsListResponse({
    this.success,
    this.statusCode,
    this.data,
    this.message,
    this.errors,
  });

  factory GetFriendsListResponse.fromJson(Map<String, dynamic> json) {
    return GetFriendsListResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      data: json['data'] == null
          ? null
          : Data.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': data?.toJson(),
        'message': message,
        'errors': errors,
      };
}
