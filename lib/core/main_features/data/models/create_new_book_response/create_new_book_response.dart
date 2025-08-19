import 'package:yourbook/core/main_features/data/models/list_books_response/book_data.dart';

class CreateNewBookResponse {
  bool? success;
  int? statusCode;
  BookData? data;
  String? message;
  dynamic errors;

  CreateNewBookResponse({
    this.success,
    this.statusCode,
    this.data,
    this.message,
    this.errors,
  });

  factory CreateNewBookResponse.fromJson(Map<String, dynamic> json) {
    return CreateNewBookResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      data: json['data'] == null
          ? null
          : BookData.fromJson(json['data'] as Map<String, dynamic>),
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
