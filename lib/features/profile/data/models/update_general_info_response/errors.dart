class Errors {
  List<String>? birthDate;

  Errors({this.birthDate});

  factory Errors.fromJson(Map<String, dynamic> json) => Errors(
        birthDate: json['birth_date'] as List<String>?,
      );

  Map<String, dynamic> toJson() => {
        'birth_date': birthDate,
      };
}
