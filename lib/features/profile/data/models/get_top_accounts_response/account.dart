class Account {
  int? userId;
  String? name;
  dynamic countryId;
  String? phone;
  int? gender;
  dynamic birthDate;
  String? avatar;
  String? email;
  int? followed;

  Account({
    this.userId,
    this.name,
    this.countryId,
    this.phone,
    this.gender,
    this.birthDate,
    this.avatar,
    this.email,
    this.followed,
  });

  factory Account.fromJson(Map<String, dynamic> json) => Account(
        userId: json['user_id'] as int?,
        name: json['name'] as String?,
        countryId: json['country_id'] as dynamic,
        phone: json['phone'] as String?,
        gender: json['gender'] as int?,
        birthDate: json['birth_date'] as dynamic,
        avatar: json['avatar'] as String?,
        email: json['email'] as String?,
        followed: json['followed'] as int?,
      );

  Map<String, dynamic> toJson() => {
        'user_id': userId,
        'name': name,
        'country_id': countryId,
        'phone': phone,
        'gender': gender,
        'birth_date': birthDate,
        'avatar': avatar,
        'email': email,
        'followed': followed,
      };
}
