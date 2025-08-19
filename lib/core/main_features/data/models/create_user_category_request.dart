class CreateUserCategoryRequest {
  String? title;

  CreateUserCategoryRequest({this.title});

  factory CreateUserCategoryRequest.fromJson(Map<String, dynamic> json) {
    return CreateUserCategoryRequest(
      title: json['title'] as String?,
    );
  }

  Map<String, dynamic> toJson() => {
        'title': title,
      };
}
