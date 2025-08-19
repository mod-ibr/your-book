
import 'dart:io';

import 'package:image_picker/image_picker.dart';

class ReplyCommentRequestModel {
  final String reply;
  final List<XFile> images;
  final List<File> audios;

  ReplyCommentRequestModel({
    required this.reply,
    required this.images,
    required this.audios,
  });

  factory ReplyCommentRequestModel.fromJson(Map<String,dynamic> json){
    return ReplyCommentRequestModel(reply: json['reply'], images: json['images'], audios: json['audios']??[]);
  }
  Map<String,dynamic> toJson(){
    return {
      "reply": reply,
      "images": images,
      "audios": audios,
    };
  }
}
