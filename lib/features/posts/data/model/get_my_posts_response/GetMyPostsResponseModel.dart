import 'Data.dart';

class GetMyPostsResponseModel {
  GetMyPostsResponseModel({
      this.success, 
      this.statusCode, 
      this.data, 
      this.message, 
      this.errors,});

  GetMyPostsResponseModel.fromJson(dynamic json) {
    success = json['success'];
    statusCode = json['status_code'];
    data = json['data'] != null ? Data.fromJson(json['data']) : null;
    message = json['message'];
    errors = json['errors'];
  }
  bool? success;
  int? statusCode;
  Data? data;
  String? message;
  dynamic errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['status_code'] = statusCode;
    if (data != null) {
      map['data'] = data?.toJson();
    }
    map['message'] = message;
    map['errors'] = errors;
    return map;
  }

}