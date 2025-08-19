class TaggedFriends {
  TaggedFriends({
      this.id, 
      this.name, 
      this.username, 
      this.email, 
      this.phone, 
      this.privacy, 
      this.avatar,});

  TaggedFriends.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    username = json['username'];
    email = json['email'];
    phone = json['phone'];
    privacy = json['privacy'];
    avatar = json['avatar'];
  }
  int? id;
  String? name;
  dynamic username;
  String? email;
  String? phone;
  String? privacy;
  String? avatar;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['username'] = username;
    map['email'] = email;
    map['phone'] = phone;
    map['privacy'] = privacy;
    map['avatar'] = avatar;
    return map;
  }

}