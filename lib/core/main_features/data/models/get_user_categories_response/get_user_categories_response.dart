import 'category.dart';

class GetUserCategoriesResponse {
  bool? success;
  int? statusCode;
  List<Category>? categories;
  String? message;
  dynamic errors;

  GetUserCategoriesResponse({
    this.success,
    this.statusCode,
    this.categories,
    this.message,
    this.errors,
  });

  factory GetUserCategoriesResponse.fromJson(Map<String, dynamic> json) {
    return GetUserCategoriesResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      categories: (json['data'] as List<dynamic>?)
          ?.map((e) => Category.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': categories?.map((e) => e.toJson()).toList(),
        'message': message,
        'errors': errors,
      };
}
