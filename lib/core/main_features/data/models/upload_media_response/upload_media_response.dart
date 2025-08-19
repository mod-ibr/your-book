import 'package:yourbook/core/main_features/data/models/list_media_response/media_data.dart';

class UploadMediaResponse {
  bool? success;
  int? statusCode;
  List<MediaData>? mediaData;

  String? message;
  dynamic errors;

  UploadMediaResponse({
    this.success,
    this.statusCode,
    this.mediaData,
    this.message,
    this.errors,
  });

  factory UploadMediaResponse.fromJson(Map<String, dynamic> json) {
    return UploadMediaResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      mediaData: (json['data'] as List<dynamic>?)
          ?.map((e) => MediaData.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': mediaData?.map((e) => e.toJson()).toList(),
        'message': message,
        'errors': errors,
      };
}
