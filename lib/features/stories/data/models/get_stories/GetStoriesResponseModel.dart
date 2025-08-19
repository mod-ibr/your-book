
import 'Data.dart';

class GetStoriesResponseModel {
  GetStoriesResponseModel({
      this.success, 
      this.statusCode, 
      this.data, 
      this.message, 
      this.errors,});

  GetStoriesResponseModel.fromJson(Map<String,dynamic> json) {
    success = json['success'];
    statusCode = json['status_code'];
    if(json['data'] != null){
      if(json['data'].runtimeType == List){
        data = null;
      }else{
        data = Data.fromJson(json['data']);
      }
    }
    // data = json['data'] != null ? Data.fromJson(json['data']) : null;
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