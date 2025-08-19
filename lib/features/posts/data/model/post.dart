import 'package:yourbook/features/posts/data/model/get_my_posts_response/reaction_data.dart';
import 'package:yourbook/features/posts/data/model/get_post_response/Author.dart';
import 'package:yourbook/features/posts/data/model/response_activity_and_moods/mood.dart';

import 'get_post_response/media.dart';
import 'get_post_response/TaggedFriends.dart';

class Post {
  Post({
    this.id,
    this.userId,
    this.content,
    this.contentBackground,
    this.location,
    this.shareLink,
    this.privacy,
    this.showInFeed,
    this.createdAt,
    this.mood,
    this.taggedFriends,
    this.taggedBooks,
    this.media,
    this.reactionSummary,
    this.author
  });

  Post.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    content = json['content'];
    contentBackground = json['content_background'];
    location = json['location'];
    shareLink = json['share_link'];
    privacy = json['privacy'];
    showInFeed = json['show_in_feed'];
    createdAt = json['created_at'];
    mood = json['mood'] != null ? Mood.fromJson(json['mood']) : null;
    author = Author.fromJson(json['author']);
    if (json['tagged_friends'] != null) {
      taggedFriends = [];
      json['tagged_friends'].forEach((v) {
        taggedFriends?.add(TaggedFriends.fromJson(v));
      });
    }
    if (json['tagged_books'] != null) {
      taggedBooks = [];
      json['tagged_books'].forEach((v) {
        taggedBooks?.add(v);
      });
    }
    if (json['media'] != null) {
      media = [];
      json['media'].forEach((v) {
        media?.add(Media.fromJson(v));
      });
    }
    if (json['reaction_summary'] != null) {
      reactionSummary = [];
      json['reaction_summary'].forEach((v) {
        reactionSummary?.add(ReactionData.fromJson(v));
      });
    }
    if (json['my_reactions'] != null) {
      json['my_reactions'].forEach((v) {
        myReaction = v['reaction'];
      });
    }
  }
  int? id;
  int? userId;
  String? content;
  String? contentBackground;
  String? location;
  String? shareLink;
  String? privacy;
  int? showInFeed;
  String? createdAt;
  Mood? mood;
  List<TaggedFriends>? taggedFriends;
  List<dynamic>? taggedBooks;
  List<Media>? media;
  List<ReactionData>? reactionSummary;
  String ? myReaction ;
  Author ? author ;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['content'] = content;
    map['content_background'] = contentBackground;
    map['location'] = location;
    map['share_link'] = shareLink;
    map['privacy'] = privacy;
    map['show_in_feed'] = showInFeed;
    map['created_at'] = createdAt;
    map['author'] = author!.toJson();
    if (mood != null) {
      map['mood'] = mood?.toJson();
    }
    if (taggedFriends != null) {
      map['tagged_friends'] = taggedFriends?.map((v) => v.toJson()).toList();
    }
    if (taggedBooks != null) {
      map['tagged_books'] = taggedBooks?.map((v) => v.toJson()).toList();
    }
    if (media != null) {
      map['media'] = media?.map((v) => v.toJson()).toList();
    }
    if (reactionSummary != null) {
      map['reaction_summary'] =
          reactionSummary?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
