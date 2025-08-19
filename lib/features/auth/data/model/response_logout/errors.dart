class Errors {
  String? message;

  Errors({this.message});

  factory Errors.fromJson(Map<String, dynamic> json) => Errors(
        message: json['message'] as String?,
      );

  Map<String, dynamic> toJson() => {
        'message': message,
      };
}
