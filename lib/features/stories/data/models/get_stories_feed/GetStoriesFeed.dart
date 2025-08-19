import 'user_story_data.dart';

class GetStoriesFeedResponse {
  GetStoriesFeedResponse({
      this.success, 
      this.statusCode, 
      this.userStoryData,
      this.message, 
      this.errors,});

  GetStoriesFeedResponse.fromJson(dynamic json) {
    success = json['success'];
    statusCode = json['status_code'];
    if (json['data'] != null) {
      userStoryData = [];
      json['data'].forEach((v) {
        userStoryData?.add(UserStoryData.fromJson(v));
      });
    }
    message = json['message'];
    errors = json['errors'];
  }
  bool? success;
  int? statusCode;
  List<UserStoryData>? userStoryData;
  String? message;
  dynamic errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['status_code'] = statusCode;
    if (userStoryData != null) {
      map['data'] = userStoryData?.map((v) => v.toJson()).toList();
    }
    map['message'] = message;
    map['errors'] = errors;
    return map;
  }

}