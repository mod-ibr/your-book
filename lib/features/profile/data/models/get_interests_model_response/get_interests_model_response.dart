import 'interests_model.dart';

class GetInterestsModelResponse {
  bool? success;
  int? statusCode;
  List<InterestsModel>? interestsModelList;
  String? message;
  dynamic errors;

  GetInterestsModelResponse({
    this.success,
    this.statusCode,
    this.interestsModelList,
    this.message,
    this.errors,
  });

  factory GetInterestsModelResponse.fromJson(Map<String, dynamic> json) {
    return GetInterestsModelResponse(
      success: json['success'] as bool?,
      statusCode: json['status_code'] as int?,
      interestsModelList: (json['data'] as List<dynamic>?)
          ?.map((e) => InterestsModel.fromJson(e as Map<String, dynamic>))
          .toList(),
      message: json['message'] as String?,
      errors: json['errors'] as dynamic,
    );
  }

  Map<String, dynamic> toJson() => {
        'success': success,
        'status_code': statusCode,
        'data': interestsModelList?.map((e) => e.toJson()).toList(),
        'message': message,
        'errors': errors,
      };
}
