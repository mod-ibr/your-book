class TaggedFriend {
  int? id;
  String? name;
  dynamic username;
  String? email;
  String? phone;
  String? privacy;
  String? avatar;

  TaggedFriend({
    this.id,
    this.name,
    this.username,
    this.email,
    this.phone,
    this.privacy,
    this.avatar,
  });

  @override
  String toString() {
    return 'TaggedFriend(id: $id, name: $name, username: $username, email: $email, phone: $phone, privacy: $privacy, avatar: $avatar)';
  }

  factory TaggedFriend.fromJson(Map<String, dynamic> json) => TaggedFriend(
        id: json['id'] as int?,
        name: json['name'] as String?,
        username: json['username'] as dynamic,
        email: json['email'] as String?,
        phone: json['phone'] as String?,
        privacy: json['privacy'] as String?,
        avatar: json['avatar'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'id': id,
        'name': name,
        'username': username,
        'email': email,
        'phone': phone,
        'privacy': privacy,
        'avatar': avatar,
      };
}
