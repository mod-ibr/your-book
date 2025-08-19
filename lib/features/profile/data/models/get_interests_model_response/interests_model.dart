class InterestsModel {
  String? title;
  int? id;

  InterestsModel({this.title, this.id});

  factory InterestsModel.fromJson(Map<String, dynamic> json) => InterestsModel(
        title: json['title'] as String?,
        id: json['id'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'id': id,
      };
}
