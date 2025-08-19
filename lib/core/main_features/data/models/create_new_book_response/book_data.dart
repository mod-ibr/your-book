// import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';

// class BookData {
//   String? title;
//   dynamic description;
//   BookPrivacyGroupValue? privacy;
//   int? categoryId;
//   int? userId;
//   DateTime? updatedAt;
//   DateTime? createdAt;
//   int? id;

//   BookData({
//     this.title,
//     this.description,
//     this.privacy,
//     this.categoryId,
//     this.userId,
//     this.updatedAt,
//     this.createdAt,
//     this.id,
//   });

//   factory BookData.fromJson(Map<String, dynamic> json) => BookData(
//         title: json['title'] as String?,
//         description: json['description'] as dynamic,
//         privacy: json['privacy'] != null
//             ? (BookPrivacyGroupValue.values[BookPrivacyGroupValue.values
//                 .indexWhere((element) => json['privacy'] is String
//                     ? (element.name == json['privacy'].toString().toLowerCase())
//                     : (element.index + 1 == json['privacy']))])
//             : null,
//         categoryId: json['category_id'] as int?,
//         userId: json['user_id'] as int?,
//         updatedAt: json['updated_at'] == null
//             ? null
//             : DateTime.parse(json['updated_at'] as String),
//         createdAt: json['created_at'] == null
//             ? null
//             : DateTime.parse(json['created_at'] as String),
//         id: json['id'] as int?,
//       );

//   Map<String, dynamic> toJson() => {
//         'title': title,
//         'description': description,
//         'privacy': privacy?.name,
//         'category_id': categoryId,
//         'user_id': userId,
//         'updated_at': updatedAt?.toIso8601String(),
//         'created_at': createdAt?.toIso8601String(),
//         'id': id,
//       };
// }
