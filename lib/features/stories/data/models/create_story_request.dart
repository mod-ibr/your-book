import 'dart:io';

class CreateStoryRequestModel {
  final String? content;
  final String privacy;
  final List<File>? images;
  final List<File>? videos;
  final List<File>? audios;
  final String? contentBackground;

  CreateStoryRequestModel({
    this.content,
    required this.privacy,
    this.images,
    this.videos,
    this.audios,
    this.contentBackground,
  });

  factory CreateStoryRequestModel.fromJson(Map<String, dynamic> json) =>
      CreateStoryRequestModel(
        privacy: json['privacy'],
        content: json['content'],
        images: json['images'],
        videos: json['videos'],
        audios: json['audios'],
        contentBackground: json['content_background'],
      );

  Map<String, dynamic> toJson() {
    return {
      'content': content ,
      'privacy': privacy,
      "content_background": contentBackground,
      // 'images': images,
      // 'videos': videos,
      // 'audios': audios,
    };
  }
}
