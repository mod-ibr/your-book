import 'dart:io';

class UploadMediaRequest {
  final File? image;
  final File? video;
  final File? audio;
  final int? bookId;

  UploadMediaRequest({
    this.image,
    this.video,
    this.audio,
    this.bookId,
  });

  factory UploadMediaRequest.fromJson(Map<String, dynamic> json) =>
      UploadMediaRequest(
        image: json['image'],
        video: json['video'],
        audio: json['audio'],
        bookId: json['book_id'],
      );

  Map<String, dynamic> toJson() => {
        'book_id': bookId,
      };
}
