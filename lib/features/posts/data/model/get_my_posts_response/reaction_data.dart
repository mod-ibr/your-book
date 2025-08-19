
class ReactionData {
  ReactionData({
    this.name,
    this.count,
  });

  ReactionData.fromJson(dynamic json) {
    name = json['name'];
    count = json['count'];
  }

  String? name;
  int? count;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['name'] = name;
    map['count'] = count;
    return map;
  }
}
