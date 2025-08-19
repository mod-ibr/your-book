import 'errors.dart';

class ResponseRegister {
  String? message;
  Errors? errors;

  ResponseRegister({this.message, this.errors});

  factory ResponseRegister.fromJson(Map<String, dynamic> json) {
    return ResponseRegister(
      message: json['message'] as String?,
      errors: json['errors'] == null
          ? null
          : Errors.fromJson(json['errors'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
        'message': message,
        'errors': errors?.toJson(),
      };
}
