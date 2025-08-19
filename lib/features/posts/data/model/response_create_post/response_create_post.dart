import 'post_data.dart';

class ResponseCreatePost {
  bool? success;
  int? statusCode;
  PostData? postData;
  String? message;
  dynamic errors;

  ResponseCreatePost({
    this.success,
    this.statusCode,
    this.postData,
    this.message,
    this.errors,
  });

  @override
  String toString() {
    return 'ResponseCreatePost(success: $success, statusCode: $statusCode, data: $postData, message: $message, errors: $errors)';
  }

  factory ResponseCreatePost.fromJson(Map<String, dynamic> json) {
    return ResponseCreatePost(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      postData: json['data'] == null
          ? null
          : PostData.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': postData?.toJson(),
        'message': message,
        'errors': errors,
      };
}
