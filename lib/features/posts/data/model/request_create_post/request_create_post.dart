import 'dart:io';

import 'package:yourbook/core/main_features/presentation/manager/book_cubit/book_cubit.dart';

class RequestCreatePost {
  String content;
  PrivacyGroupValue privacy;
  bool showInFeed;
  int? moodId;
  String? location;
  String? shareLink;
  String? contentBackground;

  List<int>? taggedFriends;
  List<int>? taggedBooks;
  List<File>? images;
  List<File>? videos;
  File? audios;
  RequestCreatePost({
    required this.content,
    required this.privacy,
    required this.showInFeed,
    this.moodId,
    this.location,
    this.shareLink,
    this.contentBackground,
    this.taggedFriends,
    this.taggedBooks,
    this.images,
    this.videos,
    this.audios,
  });

  Map<String, dynamic> toJson() => {
        'content': content,
        'privacy': privacy.name,
        'show_in_feed': showInFeed ? 1 : 0,
        'mood_id': moodId,
        'location': location,
        'share_link': shareLink,
        'tagged_friends': taggedFriends,
        'tagged_books': taggedBooks,
        "content_background": contentBackground,
        // 'images': images,
        // 'videos': videos
      };
}
