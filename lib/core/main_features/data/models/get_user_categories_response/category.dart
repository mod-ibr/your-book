class Category {
  int? id;
  int? userId;
  String? title;
  DateTime? createdAt;
  DateTime? updatedAt;

  Category({this.id, this.userId, this.title, this.createdAt, this.updatedAt});

  factory Category.fromJson(Map<String, dynamic> json) => Category(
        id: json['id'] as int?,
        userId: json['user_id'] as int?,
        title: json['title'] as String?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        updatedAt: json['updated_at'] == null
            ? null
            : DateTime.parse(json['updated_at'] as String),
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'user_id': userId,
        'title': title,
        'created_at': createdAt?.toIso8601String(),
        'updated_at': updatedAt?.toIso8601String(),
      };
}
