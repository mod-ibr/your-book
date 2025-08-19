
import 'dart:io';

import 'package:image_picker/image_picker.dart';

class CreateCommentRequestModel {
  final String comment;
  final List<XFile> images;
  final List<File> audios;

  CreateCommentRequestModel({
    required this.comment,
    required this.images,
    required this.audios,
  });
  
  factory CreateCommentRequestModel.fromJson(Map<String,dynamic> json){
    return CreateCommentRequestModel(comment: json['comment'], images: json['images'], audios: json['audios']??[]);
  }
  Map<String,dynamic> toJson(){
    return {
      "comment": comment,
      "images": images,
      "audios": audios,
    };
  }
}
