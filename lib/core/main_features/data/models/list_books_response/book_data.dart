import 'package:yourbook/core/main_features/data/models/list_media_response/media_data.dart';

class BookData {
  int? id;
  int? userId;
  String? title;
  dynamic description;
  String? privacy;
  int? categoryId;
  DateTime? createdAt;
  DateTime? updatedAt;
  int? parentId;
  List<BookData>? subBooks;
  List<MediaData>? bookMediaList;

  BookData({
    this.id,
    this.userId,
    this.title,
    this.description,
    this.privacy,
    this.categoryId,
    this.createdAt,
    this.updatedAt,
    this.parentId,
    this.subBooks,
    this.bookMediaList,
  });

  factory BookData.fromJson(Map<String, dynamic> json) => BookData(
        id: json['id'] as int?,
        userId: json['user_id'] as int?,
        title: json['title'] as String?,
        description: json['description'] as dynamic,
        privacy: json['privacy'] as String?,
        categoryId: json['category_id'] as int?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.parse(json['updated_at'] as String),
        parentId: json['parent_id'] as int?,
        subBooks: (json['children'] as List<dynamic>?)
            ?.map((e) => BookData.fromJson(e as Map<String, dynamic>))
            .toList(),
        bookMediaList: (json['media'] as List<dynamic>?)
            ?.map((e) => MediaData.fromJson(e as Map<String, dynamic>))
            .toList(),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'title': title,
        'description': description,
        'privacy': privacy,
        'category_id': categoryId,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
        'parent_id': parentId,
        'children': subBooks?.map((e) => e.toJson()).toList(),
        'media': bookMediaList?.map((e) => e.toJson()).toList(),
      };
}
