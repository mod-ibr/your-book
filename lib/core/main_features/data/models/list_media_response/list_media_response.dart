import 'list_media_data.dart';

class ListMediaResponse {
  bool? success;
  int? statusCode;
  ListMediaData? listMediaData;
  String? message;
  dynamic errors;

  ListMediaResponse({
    this.success,
    this.statusCode,
    this.listMediaData,
    this.message,
    this.errors,
  });

  factory ListMediaResponse.fromJson(Map<String, dynamic> json) {
    return ListMediaResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      listMediaData: json['data'] == null
          ? null
          : ListMediaData.fromJson(json['data'] as Map<String, dynamic>),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': listMediaData?.toJson(),
        'message': message,
        'errors': errors,
      };
}
