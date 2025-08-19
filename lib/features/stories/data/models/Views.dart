class Views {
  Views({
      this.id, 
      this.name, 
      this.username, 
      this.email, 
      this.phone, 
      this.privacy, 
      this.avatar, 
      this.viewAt,});

  Views.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    username = json['username'];
    email = json['email'];
    phone = json['phone'];
    privacy = json['privacy'];
    avatar = json['avatar'];
    viewAt = json['view_at'];
  }
  int? id;
  String? name;
  dynamic username;
  String? email;
  String? phone;
  String? privacy;
  String? avatar;
  String? viewAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    map['username'] = username;
    map['email'] = email;
    map['phone'] = phone;
    map['privacy'] = privacy;
    map['avatar'] = avatar;
    map['view_at'] = viewAt;
    return map;
  }

}