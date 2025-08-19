import 'errors.dart';

class ResponseLogout {
  List<dynamic>? data;
  Errors? errors;

  ResponseLogout({this.data, this.errors});

  factory ResponseLogout.fromJson(Map<String, dynamic> json) {
    return ResponseLogout(
      data: json['data'] as List<dynamic>?,
      errors: json['errors'] == null
          ? null
          : Errors.fromJson(json['errors'] as Map<String, dynamic>),
    );
  }

  Map<String, dynamic> toJson() => {
        'data': data,
        'errors': errors?.toJson(),
      };
}
