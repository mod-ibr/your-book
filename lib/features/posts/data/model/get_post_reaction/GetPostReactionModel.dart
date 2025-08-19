

import 'package:yourbook/features/posts/data/model/get_post_reaction/user_reaction_data.dart';

class GetPostReactionModel {
  GetPostReactionModel({
      this.success, 
      this.statusCode, 
      this.data, 
      this.message, 
      this.errors,});

  GetPostReactionModel.fromJson(dynamic json) {
    success = json['success'];
    statusCode = json['status_code'];
    if(json['data'] != null){
      Map<String,dynamic> dataBody = json['data'];
      data = [];
      dataBody.forEach((key, value) {
        data!.add(UserReactionData.fromJson({key:value}));
      });
    }
    message = json['message'];
    errors = json['errors'];
  }
  bool? success;
  int? statusCode;
  List<UserReactionData>? data;
  String? message;
  dynamic errors;
}