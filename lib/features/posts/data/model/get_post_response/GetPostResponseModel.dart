
import 'package:yourbook/features/posts/data/model/post.dart';

class GetPostResponseModel {
  GetPostResponseModel({
      this.success, 
      this.statusCode, 
      this.post,
      this.message, 
      this.errors,});

  GetPostResponseModel.fromJson(dynamic json) {
    success = json['success'];
    statusCode = json['status_code'];
    post = json['data'] != null ? Post.fromJson(json['data']) : null;
    message = json['message'];
    errors = json['errors'];
  }
  bool? success;
  int? statusCode;
  Post? post;
  String? message;
  dynamic errors;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['success'] = success;
    map['status_code'] = statusCode;
    if (post != null) {
      map['data'] = post?.toJson();
    }
    map['message'] = message;
    map['errors'] = errors;
    return map;
  }

}