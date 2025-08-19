import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';

class CreateNewBookRequest {
  String? title;
  String? description;
  PrivacyGroupValue? privacy;
  int? categoryId;
  int? parentId;

  CreateNewBookRequest({
    this.title,
    this.description,
    this.privacy,
    this.categoryId,
    this.parentId,
  });

  factory CreateNewBookRequest.fromJson(Map<String, dynamic> json) {
    return CreateNewBookRequest(
      title: json['title'] as String?,
      description: json['description'] as String?,
      privacy: json['privacy'] != null
          ? (PrivacyGroupValue.values[PrivacyGroupValue.values
              .indexWhere((element) => json['privacy'] is String
                  ? (element.name == json['privacy'].toString().toLowerCase())
                  : (element.index + 1 == json['privacy']))])
          : null,
      categoryId: json['category_id'] as int?,
      parentId: json['parent_id'] as int?,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'privacy': privacy?.name,
        'category_id': categoryId,
        'parent_id': parentId,
      };
}
