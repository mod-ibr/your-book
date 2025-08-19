
class Commenter {
  Commenter({
    required this.name,
    required this.id,
    required this.avatar,
    required this.email,
  });

  String name;
  int id;
  String avatar;
  String email;

  factory Commenter.fromJson(Map<dynamic, dynamic> json) => Commenter(
    name: json["name"],
    id: json["id"],
    avatar: json["avatar"],
    email: json["email"],
  );

  Map<dynamic, dynamic> toJson() => {
    "name": name,
    "id": id,
    "avatar": avatar,
    "email": email,
  };
}
