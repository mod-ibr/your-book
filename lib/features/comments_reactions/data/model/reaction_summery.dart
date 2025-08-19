
class ReactionSummary {
  ReactionSummary({
    required this.name,
    required this.count,
  });

  String name;
  int count;

  factory ReactionSummary.fromJson(Map<dynamic, dynamic> json) => ReactionSummary(
    name: json["name"],
    count: json["count"],
  );

  Map<dynamic, dynamic> toJson() => {
    "name": name,
    "count": count,
  };
}
