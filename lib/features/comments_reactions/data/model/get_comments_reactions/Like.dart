
class ReactionModel {
  ReactionModel({
      this.name, 
      this.avatar, 
      this.email, 
      this.reaction,});

  ReactionModel.fromJson(dynamic json) {
    name = json['name'];
    avatar = json['avatar'];
    email = json['email'];
    reaction = json['reaction'];
  }
  String? name;
  String? avatar;
  String? email;
  String? reaction;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['avatar'] = avatar;
    map['email'] = email;
    map['reaction'] = reaction;
    return map;
  }

}