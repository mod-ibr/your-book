import '../list_books_response/book_data.dart';

class ShowBookResponse {
  bool? success;
  int? statusCode;
  BookData? bookData;
  String? message;
  dynamic errors;

  ShowBookResponse({
    this.success,
    this.statusCode,
    this.bookData,
    this.message,
    this.errors,
  });

  factory ShowBookResponse.fromJson(Map<String, dynamic> json) {
    return ShowBookResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      bookData: json['data'] == null
          ? null
          : BookData.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': bookData?.toJson(),
        'message': message,
        'errors': errors,
      };
}
