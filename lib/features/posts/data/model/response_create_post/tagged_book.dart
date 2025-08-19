class TaggedBook {
  String? title;
  dynamic description;
  int? bookId;
  dynamic parentId;
  String? privacy;
  int? userId;
  DateTime? createdAt;
  dynamic category;

  TaggedBook({
    this.title,
    this.description,
    this.bookId,
    this.parentId,
    this.privacy,
    this.userId,
    this.createdAt,
    this.category,
  });

  @override
  String toString() {
    return 'TaggedBook(title: $title, description: $description, bookId: $bookId, parentId: $parentId, privacy: $privacy, userId: $userId, createdAt: $createdAt, category: $category)';
  }

  factory TaggedBook.fromJson(Map<String, dynamic> json) => TaggedBook(
        title: json['title'] as String?,
        description: json['description'] as dynamic,
        bookId: json['book_id'] as int?,
        parentId: json['parent_id'] as dynamic,
        privacy: json['privacy'] as String?,
        userId: json['user_id'] as int?,
        createdAt: json['created_at'] == null
            ? null
            : DateTime.parse(json['created_at'] as String),
        category: json['category'] as dynamic,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'description': description,
        'book_id': bookId,
        'parent_id': parentId,
        'privacy': privacy,
        'user_id': userId,
        'created_at': createdAt?.toIso8601String(),
        'category': category,
      };
}
