import 'books_data.dart';

class ListBooksResponse {
  bool? success;
  int? statusCode;
  BooksData? booksData;
  String? message;
  dynamic errors;

  ListBooksResponse({
    this.success,
    this.statusCode,
    this.booksData,
    this.message,
    this.errors,
  });

  factory ListBooksResponse.fromJson(Map<String, dynamic> json) {
    return ListBooksResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      booksData: json['data'] == null
          ? null
          : BooksData.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': booksData?.toJson(),
        'message': message,
        'errors': errors,
      };
}
