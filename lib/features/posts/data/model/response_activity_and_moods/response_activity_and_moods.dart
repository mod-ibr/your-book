import 'activity.dart';

class ResponseActivityAndMoods {
  bool? success;
  int? statusCode;
  List<Activity>? activities;
  String? message;
  dynamic errors;

  ResponseActivityAndMoods({
    this.success,
    this.statusCode,
    this.activities,
    this.message,
    this.errors,
  });

  @override
  String toString() {
    return 'ResponseActivityAndMoods(success: $success, statusCode: $statusCode, data: $activities, message: $message, errors: $errors)';
  }

  factory ResponseActivityAndMoods.fromJson(Map<String, dynamic> json) {
    return ResponseActivityAndMoods(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      activities: (json['data'] as List<dynamic>?)
          ?.map((e) => Activity.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': activities?.map((e) => e.toJson()).toList(),
        'message': message,
        'errors': errors,
      };
}
