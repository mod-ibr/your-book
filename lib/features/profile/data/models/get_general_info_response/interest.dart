class Interest {
  String? title;
  int? id;

  Interest({this.title, this.id});

  factory Interest.fromJson(Map<String, dynamic> json) => Interest(
        title: json['title'] as String?,
        id: json['id'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'title': title,
        'id': id,
      };
}
