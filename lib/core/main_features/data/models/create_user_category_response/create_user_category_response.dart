import 'package:yourbook/core/main_features/data/models/get_user_categories_response/category.dart';

class CreateUserCategoryResponse {
  bool? success;
  int? statusCode;
  Category? category;
  String? message;
  dynamic errors;

  CreateUserCategoryResponse({
    this.success,
    this.statusCode,
    this.category,
    this.message,
    this.errors,
  });

  factory CreateUserCategoryResponse.fromJson(Map<String, dynamic> json) {
    return CreateUserCategoryResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      category: json['data'] == null
          ? null
          : Category.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': category?.toJson(),
        'message': message,
        'errors': errors,
      };
}
